#!/usr/bin/env sh
#
# Check that a built package actually works.
#
#   ./packaging/smoke-test.sh dist/etamil-linux-x64.tar.gz
#
# Run by the release workflow before anything is published: a package that
# cannot execute its own examples is not a package, and finding that out after
# the release is worse than failing the build.
#
# This is a script rather than a block of YAML on purpose. The checks involve
# Tamil literals and a piped stdin, both of which are easy to get wrong through
# a workflow's quoting, and impossible to test without pushing a tag. Here it
# can be run locally exactly as CI runs it.

set -eu

ARCHIVE="${1:-}"
[ -n "$ARCHIVE" ] || { echo "usage: $0 <archive>" >&2; exit 2; }
[ -f "$ARCHIVE" ] || { echo "no such archive: $ARCHIVE" >&2; exit 2; }

ARCHIVE="$(cd "$(dirname "$ARCHIVE")" && pwd)/$(basename "$ARCHIVE")"
BASE="$(basename "$ARCHIVE")"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"

case "$BASE" in
    # The Windows runner's Git Bash has no unzip (the image dropped it), and its
    # tar is GNU tar, which cannot read zip. Python's zipfile is on every runner.
    *.zip)
        if command -v unzip >/dev/null 2>&1; then
            unzip -q "$ARCHIVE"
        else
            PY="$(command -v python3 || command -v python)" || { echo "need unzip or python to open $BASE" >&2; exit 2; }
            "$PY" -m zipfile -e "$ARCHIVE" .
        fi
        ;;
    # -o: do not restore the archive's owner. A non-root user cannot, and
    # Android's tar fails the whole extraction trying; GNU tar and macOS's
    # bsdtar read -o the same way.
    *.tar.gz) tar -x -z -o -f "$ARCHIVE" ;;
    *)        echo "unrecognized archive: $BASE" >&2; exit 2 ;;
esac

DIR="${BASE%.tar.gz}"
DIR="${DIR%.zip}"
[ -d "$DIR" ] || { echo "archive did not contain $DIR" >&2; ls -la >&2; exit 1; }

BIN="$DIR/etamil"
if [ -f "$BIN.exe" ]; then
    BIN="$BIN.exe"
fi
[ -x "$BIN" ] || { echo "no runnable binary at $BIN" >&2; ls -la "$DIR" >&2; exit 1; }

# ETAMIL_PATH is what makes  இறக்கு "nUlakam/paNam/paNam.qmz"  resolve from anywhere,
# so testing without it would miss the thing most likely to be packaged wrong.
ETAMIL_PATH="$WORK/$DIR"
export ETAMIL_PATH

failures=0

# expect <description> <substring> <file-or-empty-for-no-stdin> <program...>
#
# Output is captured and matched with `case` rather than piped to grep: `grep -q`
# exits at the first match and closes the pipe, which under `set -o pipefail`
# turns a passing check into a SIGPIPE failure. Capturing also means the log
# shows what actually came out when a check fails.
expect() {
    description="$1"
    wanted="$2"
    stdin_file="$3"
    shift 3

    if [ -n "$stdin_file" ]; then
        output="$("$@" < "$stdin_file" 2>&1)" || {
            echo "FAIL  $description — exited non-zero"
            echo "$output" | sed 's/^/        /'
            failures=$((failures + 1))
            return 0
        }
    else
        output="$("$@" 2>&1)" || {
            echo "FAIL  $description — exited non-zero"
            echo "$output" | sed 's/^/        /'
            failures=$((failures + 1))
            return 0
        }
    fi

    case "$output" in
        *"$wanted"*)
            echo "ok    $description"
            ;;
        *)
            echo "FAIL  $description — expected to see: $wanted"
            echo "$output" | sed 's/^/        /'
            failures=$((failures + 1))
            ;;
    esac
}

echo "Testing $BASE"

expect "reports its version" "etamil" "" "$BIN" --version

echo "950000" > income.txt
expect "runs the income tax example" "High Tax Bracket" income.txt \
    "$BIN" --vm "$DIR/examples/basic_samples/example.qmz"

expect "runs the accounting cycle" "சொத்து" "" \
    "$BIN" --vm "$DIR/examples/finance/kaNakkiyal.qmz"

# The standard library, reached through ETAMIL_PATH from a directory that has
# no nUlakam of its own.
printf 'இறக்கு "nUlakam/paNam/paNam.qmz";\nஅச்சு ரூபாய்(12345678.5);\n' > money.qmz
expect "resolves nUlakam through ETAMIL_PATH" "1,23,45,678.50" "" \
    "$BIN" --vm money.qmz

# --check must reject a bad program, so a non-zero exit here is the pass. Run
# separately because `expect` treats that as a failure.
printf 'ஈர்ம கொடியா = [1,2];\n' > bad.qmz
if "$BIN" --check bad.qmz > check.out 2>&1; then
    echo "FAIL  --check accepts a type error"
    sed 's/^/        /' check.out
    failures=$((failures + 1))
else
    case "$(cat check.out)" in
        *"கொடியா"*) echo "ok    --check rejects a type error" ;;
        *)
            echo "FAIL  --check failed without naming the variable"
            sed 's/^/        /' check.out
            failures=$((failures + 1))
            ;;
    esac
fi

# The language server must start and answer the protocol handshake. It stops when
# its input ends, and on a slow machine (the Android emulator) closing the input
# straight after the request can cut the reply off, even in the middle. So the
# input is held open, the reply is read from a file, and the server is stopped
# once the reply is there or the wait runs out.
LSP="$DIR/etamil-lsp"
if [ -f "$LSP.exe" ]; then
    LSP="$LSP.exe"
fi
[ -x "$LSP" ] || { echo "FAIL  no runnable language server at $LSP"; failures=$((failures + 1)); }
if [ -x "$LSP" ]; then
    request='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"processId":null,"capabilities":{},"rootUri":null}}'
    : > lsp.out
    { printf 'Content-Length: %s\r\n\r\n%s' "${#request}" "$request"; sleep 12; } </dev/null 2>/dev/null | "$LSP" > lsp.out 2>/dev/null &
    lsp_pid=$!
    n=0
    while [ "$n" -lt 12 ]; do
        case "$(cat lsp.out)" in *'"hoverProvider"'*) break ;; esac
        n=$((n + 1))
        sleep 1
    done
    kill "$lsp_pid" 2>/dev/null || true
    reply="$(cat lsp.out)"
    case "$reply" in
        *'"capabilities"'*'"hoverProvider"'*) echo "ok    the language server answers initialize" ;;
        *)
            echo "FAIL  the language server did not answer initialize"
            echo "$reply" | sed 's/^/        /'
            failures=$((failures + 1))
            ;;
    esac
fi

# Reaching a website by name: off unless asked for, so a release does not fail
# because the network blinked. The Android emulator run turns it on, because
# name lookup is the one thing that package exists to get right.
if [ "${ETAMIL_SMOKE_NET:-0}" = 1 ]; then
    printf '%s\n' \
        'விடை = வலை_பெறு("https://example.com", இன்மை);' \
        '(தவறா(விடை)) எனில் { அச்சு "வலை தோல்வி: " & தவறு_மதிப்பு(விடை); }' \
        'அச்சு "வலை நிலை " & மதிப்பு(விடை).நிலைக்_குறி;' > net.qmz
    expect "reaches a website by name" "வலை நிலை 200" "" "$BIN" --vm net.qmz
fi

echo
if [ "$failures" -eq 0 ]; then
    echo "$BASE works"
else
    echo "$failures check(s) failed"
    exit 1
fi
