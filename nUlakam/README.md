# nUlakam — the eTamil standard library

Written in eTamil, not Rust. That is the point: if the standard library
needed a systems language, the DSL would not be sufficient for the
frameworks built on top of it.

```etamil
இறக்கு "nUlakam/paNam/paNam.qmz";

அச்சு rUpAy(12345678.5);        // ₹1,23,45,678.50
```

## Modules

| File | Contents |
|---|---|
| `atippatY/col.qmz` | strings — `quNtu` `qEtu` `ozuwku` `qotawkukiRaqA` `mutikiRaqA` `qirumpaccey` `itamirunqu_nirappu` |
| `atippatY/kaNiqam.qmz` | math — `muzumaqippu` `ciRiyaqu` `periyaqu` `kUttu` `carAcari` `caqavIqam` `வர்க்கமூலம்` |
| `atippatY/aNi.qmz` | arrays — `uLLaqA` `itam_kAN` `qalYkIz` `vettu` `pulam_etu` `kAliyA` |
| `atippatY/poruL.qmz` | records — `புலம்_உள்ளதா` `புலம்_அல்லது` `pulawkaL` `maqippItukaL` `kAliyA_paqivEtu` |
| `cOqaZY/cOqaZY.qmz` | tests — `cOqaZY_qotakkam` `uRuqicey` `camam` `vERupatu` `cEr_Ottam` `cOqaZY_mutivu` |
| `kOppumuRY/kOppumuRY.qmz` | the file system — `pAqY_iNY` `atippeyar` `kOppaka_peyar` `nItci` `peyar_mattum` `pAqY_iyalpAkku` `kOppakamA` `kOppaka_pattiyal` `kOppaka_nata` `nItciyAl_kOppukaL` `viZAtiyY_nALAka` |
| `vaZporuL/vaZporuL.qmz` | hardware, one API for Raspberry Pi, the simulated board and (through artino) Arduino — `palakY` `muZY_veLiyItu` `muZY_ezuqu` `muZY_pati` `muZY_mARRu` `oppumY_pati` `milli_noti` `kAqqiru` `qotar_qiRa` `qotar_vari_pati` `qotar_vari_ezuqu` `qotar_mUtu` `oli_ezuppu` `oli_niRuqqu` `kAval_qotawku` `kAval_puquppi`, and `போலி_*` for tests. On the VM: `ETAMIL_BOARD=sim` anywhere, a Raspberry Pi's GPIO, serial ports on Linux and macOS |
| `vaZporuL/yUnO.qmz` `nAnO.qmz` `mekA.qmz` `pIkO.qmz` `rAspY.qmz` | one board each — Uno, Nano, Mega, Pico and Pico 2, Raspberry Pi: the hardware API plus the board's pin names under the same names everywhere, `viLakku_muZY` `oppumY_0`… `oppumY_millivOlt` `USB_quRY` `qotar1_quRY`…; the Pi's `qalYppu_muZY` maps header pins to BCM. artino refuses a board file that does not match `--board` |
| `vawki/vatti.qmz` | interest — `eLiya_vatti` `nALAnqa_vatti` `kUttu_vatti` `muqirvuq_qokY` `அடுக்கு` `nAtkaL` |
| `vawki/kataZ.qmz` | loans — `mAqaq_qavaNY` `muZvariq_qavaNYkaL` `moqqa_vatti` `moqqaq_qiruppi` `muZkUttiyE_atYqqAl` |
| `vawki/coqqu.qmz` | asset classification — `viqimuRYkaLY_ERRu` `vakYppatuqqu` `oqukkItu` `caripArkkappatAqavY` |
| `cawkili/fabric.qmz` | Hyperledger Fabric — `nuzYvu` `maqippitu` `camarppi` `mINtum_camarppi` `mOqalA` |
| `upi/vilAcam.qmz` | UPI addresses and pay links — `mukavari_cariyA` `qokY_cariyA` `qokY_urY` `paNam_iNYppu` `iNYppYp_pati` |
| `upi/nilYmY.qmz` | UPI payment states — `paNam_vanqaqA` `caripArkkavA` `nakarvu_cariyA` `nakarqqu` |
| `nAtkAtti/nAL.qmz` | dates — `nAL_cellupatiyA` `nAL_Akku` `nettANtA` `mAqa_nAtkaL` `mAqa_iRuqi` `mAqawkaLYk_kUttu` `ANtukaLYk_kUttu` `mutinqa_mAqawkaL` `pakuqi_mAqawkaL` `vAranAL` `niqiyANtiZ_qotakka_ANtu` `kAl_ANtu_eN` |
| `nAtkAtti/vElYnAL.qmz` | working days — `nAtkAtti_Akku` `vElY_nALA` `atuqqa_vElY_nAL` `nakarqqi_vElY_nAL` `vElY_nAtkaLYk_kUttu` `vElY_nAtkaLY_eNNu` `mutivu_nAL` `paNi_attavaNY` `uruttu` |
| `kaNakkiyal/kaNakkukaL.qmz` | chart of accounts — `vakY_coqqu` `vakY_poRuppu` `kaNakku_Akku` `cellupatiyA` `paRRu_iyalpA` `kaNakku_qEtu` `vakYyAl_vatikattu` |
| `kaNakkiyal/pErEtu.qmz` | journal and ledger — `paRRu_varicY` `varavu_varicY` `parivarqqaZY_Akku` `camanilYyA` `paqivitu` `kaNakku_iruppu` `kAlam_vatikattu` |
| `kaNakkiyal/vari.qmz` | GST entries — `vari_qokY` `atippatYyY_piri` `mAnila_pirippu` `viRpaZY_parivarqqaZY` `koLmuqal_parivarqqaZY` `varavu_kuRippu` `eqir_paqivu` |
| `kaNakkiyal/kAlam.qmz` | accounting periods — `kAlam_Akku` `inqiya_ANtu` `nAtkAtti_ANtu` `kAlaqqil_uLLaqA` `varYyilA` |
| `kaNakkiyal/oqukkItu.qmz` | allocation and ageing — `oqukkItu_Akku` `payaZpatuqqappattaqu` `niluvYq_qokY` `oqukku` `vayaqu_attavaNY` |
| `kaNakkiyal/aRikkYkaL.qmz` | the statements — `இருப்பாய்வு` `வருமான_அறிக்கை` `இருப்புநிலை` `paNappuzakka_aRikkY` `kaNakku_aRikkY` |
| `kaNakkiyal/niRuvaZam.qmz` | entities and currency — `niRuvaZam_Akku` `niRuvaZa_vatikattu` `mARRu_vikiqam_Akku` `atippatYkku_mARRu` `aZZiya_vERupAtu` |
| `kaNakkiyal/mutippu.qmz` | period close — `mutippu_parivarqqaZY` `ANtY_muti` `mutikkappattaqA` |
| `kaNakkiyal/qEymAZam.qmz` | depreciation — `nErkOttu_ANtu` `kuRYyum_ANtu` `pakuqi_ANtu` `nErkOttu_attavaNY` `kuRYyum_attavaNY` `qokuqi_qEyvu` |
| `kaNakkiyal/Uqiyam.qmz` | payroll — `moqqac_campaLam` `nAtkaLukku_ERpa` `varamputaZ_pawkaLippu` `qakuqikkuL_pawkaLippu` `patinilY_vari` `paNikkotY` `campaLac_cIttu` |
| `kaNakkiyal/vari_vikiqam.qmz` | tax rates — `vikiqam_qEtu` `patikaLY_ERRu` `pati_vari_kaNakkitu` `uL_mAnilamA` `mAnilap_peyar` |
| `celavu/nilYyam.qmz` | cost centres, objects and elements — `nilYyam_Akku` `uRpaqqi_nilYyamA` `vakYyAl_nilYyawkaL` `celavup_poruL_Akku` `kURu_Akku` `mARum_pakuqi` `nilYyAZa_pakuqi` |
| `celavu/celavu_qAL.qmz` | the cost sheet — `nukarnqa_porutkaL` `muqaZmYc_celavu` `qoziRcAlYc_celavu` `uRpaqqic_celavu` `viRpaZYc_celavu` `alakukkuc_celavu` `celavuq_qAL_Akku` |
| `celavu/mElnilY.qmz` | overhead absorption — `uLvAwkal_vikiqam` `uLvAwkiyaqu` `uLvAwkal_vERupAtu` `aqika_uLvAwkalA` `nilYyawkaLukkup_pakir` `cEvYyY_maRupakir` |
| `celavu/niyamam.qmz` | standard costing variances — `poruL_vIqa_vERupAtu` `poruL_payaZpAttu_vERupAtu` `Uqiya_vIqa_vERupAtu` `Uqiya_qiRaZ_vERupAtu` `viRpaZY_aLavu_vERupAtu` `cAqakamA` `vERupAttu_urY` |
| `celavu/pawkaLippu.qmz` | marginal costing and CVP — `alaku_pawkaLippu` `lApam` `pawkaLippu_vikiqam` `camanilY_alakukaL` `pAqukAppu_varampu` `ilakku_alakukaL` `alaku_vaLaqqiRku_pawkaLippu` |
| `celavu/mILpakirvu.qmz` | reciprocal service apportionment — `cEvY_nilYyam_Akku` `iru_cEvY_orEcamayam` `mINtum_pakir` `patinilYp_pakirvu` `patinilY_varicY_vERupAtu` |
| `celavu/ceyalmuRY.qmz` | process costing and equivalent units — `iyalpu_izappu_alakukaL` `alakukkAZa_celavu` `acAqAraNa_izappiZ_maqippu` `ceyalmuRYyYk_kaNakkitu` `carAcari_camamAZa_alakukaL` `hpihpO_camamAZa_alakukaL` |
| `celavu/ceyalpAtu.qmz` | activity-based costing — `ceyalpAtu_Akku` `iyakki_vikiqam` `qayArippiZ_mElnilY` `kuRukku_mAZiyam` `payaZaLikkumA` |
| `qittam/pakuppu.qmz` | the work breakdown structure — `kaNu_Akku` `cEykaL` `ilYk_kaNuvA` `vElYq_qokuppukaL` `uL_kUttal` `Azam` `nURu_viqi_cariyA` `viqiyY_caripAr` |
| `qittam/kattuppAtu.qmz` | control accounts, time-phased budget and reserves — `kattuppAttuk_kaNakku_Akku` `kattamYppY_caripAr` `qirattiya_niqi` `aLavIttu_atippatY` `aZumaqiqqa_niqi` `iruppY_vituvi` |
| `qittam/Ittu_maqippu.qmz` | earned value — `muRY_0_100` `muRY_50_50` `muRY_mYlkaRkaL` `Ittiya_maqippu` `celavu_vERupAtu` `kAla_vERupAtu` `celavuc_ceyalqiRaZ` `mutikkaq_qEvYyAZa_qiRaZ` `nilavaram` |
| `qittam/pAqY.qmz` | the critical path — `ceyal_Akku` `valYyYk_kaNakkitu` `katumYyAZavY` `peRu_pulam` `cuzaRci_uLLaqA` `uNarqiRaZ_valYyA` |
| `qittam/curukkal.qmz` | crashing — `ceyal_nEra_celavu` `celavuc_carivu` `aqikapatca_curukkam` `malivAZa_vEtpALar` `kUttuc_carivu` `moqqac_celavu` `qAmaqac_celavutaZ` |
| `itar/itar.qmz` | the risk register — `itar_Akku` `eqirpArppu` `moqqa_eqirpArppu` `itar_maqippeN` `paqilaLippu_cariyA` `eWciya_itar` `paqilaLippu_payaZuLLaqA` `qaRceyal_iruppYk_kaNakkitu` `mElANmY_iruppYk_kaNakkitu` `kiLYkaLiZ_eqirpArppu` `ciRanqa_mutivu` |
| `itar/mUZRuppuLLi.qmz` | three-point estimation — `muppuLLi_Akku` `pIttA_carAcari` `mukkONa_carAcari` `niyama_vilakal` `paraval` `pAqY_carAcari` `pAqY_paraval` `pAqY_vilakal` `nikazqakavu_icat` `ilakku_nikazqakavu` `nampikkY_kAlam` |
| `vaLam/vaLam.qmz` | resources and effective-dated rates — `vaLam_Akku` `vikiqap_paqivu` `vikiqaqqYq_qEtu` `mElaqika_vikiqam` `kAlaq_qiRaZ` `kitYkkum_maNikaL` `payaZpAttu_vikiqam` `kattaNa_vikiqam` |
| `vaLam/nEraqqAL.qmz` | timesheets — `nEra_uLLItu` `uLLIttYc_caripAr` `mikYp_paqivA` `nilY_mARRam_cariyA` `ERRavY_mattum` `qALYk_kaNakkitu` `paNikku_moqqam` `kattaNa_maNikaL` |
| `vaLam/paqivu.qmz` | project cost into the ledger — `natappuk_kaNakkuk_kuRi` `uzYppup_paqivu` `poruL_paqivu` `mElnilYp_paqivu` `varuvAyp_paqivu` `vilYppattiyal_paqivu` `Ittiya_celavu` `kAlam_varY_celavu` `celavY_oppitu` |
| `varuvAy/oppanqam.qmz` | Ind AS 115 steps 1-4 — `oppanqam_uLLaqA` `katamY_Akku` `qaZik_katamYyA` `mARum_eqirpArppu` `mika_vAyppAZa_qokY` `kattuppAttutaZ` `parimARRa_maqippu` `katamYkaLukku_oqukku` `eWciya_muRY` `qaLLupatiyY_oqukku` |
| `varuvAy/muZZERRam.qmz` | step 5, progress and revenue — `kAlappOkkilA` `celavu_muZZERRam` `veLiyIttu_muZZERRam` `niRuvAqa_poruLutaZ_varuvAy` `iquvarY_varuvAy` `inqak_kAlaqqu_varuvAy` `mItpaLavu_varuvAy` `varuvAy_nilavaram` |
| `varuvAy/mARRam.qmz` | contract modifications — `mARRam_Akku` `qaZi_oppanqamA` `mARRa_vakY` `eWciya_maqippu` `eWciya_alaku_maqippu` `pitippuq_qokY` `mUZRu_vaziyum` `mARRaqqYp_payaZpatuqqu` |
| `varuvAy/mukavar.qmz` | principal or agent — `kuRiyIttu_eNNikkY` `muqaZmY_varuvAy` `mukavar_varuvAy` `varuvAyY_aLavitu` `iru_vaziyum` |
| `varuvAy/iruppukaL.qmz` | contract assets and liabilities — `oppanqa_nilY` `urimY_vakY` `qEkkaq_qokY` `vilYppattiyal_nikaram` `oppanqawkaLYq_qoku` `qavaRAka_nikaramittAl` |
| `varuvAy/oppanqac_celavu.qmz` | contract costs, and onerous contracts under Ind AS 37 — `peRuqal_celaviZ_vakY` `niRYvERRal_celaviZ_vakY` `kazippuq_qokY` `muqalIttuk_kuRYvu` `qavirkka_mutiyAqa_celavu` `nattam_qarumA` `nattak_kaNakku` |
| `nErativari/varumAZam.qmz` | the five heads and loss set-off — `campaLa_varumAZam` `nikara_ANtu_maqippItu` `vAtakYc_coqqu_varumAZam` `conqa_vIttu_varumAZam` `vIttu_izappY_Itucey` `kuRiyIttuc_celavu` `mUlaqaZa_AqAyam` `Ituceyya_mutiyumA` `IttYc_cey` `moqqa_varumAZam` |
| `nErativari/kazivukaL.qmz` | Chapter VI-A deductions — `kazivu_Akku` `qaZi_varampu` `kUttuk_kazivukaL` `mIqamuLLa_itam` `naZkotYk_kazivu` `aZumaqikkaqqakka_kazivu` `varumAZaqqY_vattamitu` `moqqa_varikkuriya_varumAZam` |
| `nErativari/varikkaNakku.qmz` | total income to tax payable — `atippatY_vari` `qaLLupatiyYk_kaNakkitu` `mElvari_qokY` `viLimpu_nivAraNam` `kazivu_vari` `variyY_vattamitu` `variyYk_kaNakkitu` `muRYkaLY_oppitu` |
| `nErativari/mUlavari.qmz` | tax deducted at source — `pirivu_Akku` `pitikka_vENtumA` `pitiqqa_atippatY` `payaZpatum_vIqam` `pitiqqaq_qokY` `ANtup_pitiqqam` `pitikkAqa_vatti` `campaLa_pitiqqam` |
| `nErativari/muZvari.qmz` | advance tax and interest — `maqippitta_vari` `mUqqavar_vilakku` `muZvariq_qavaNYkaL` `qavaNY_attavaNYyY_Akku` `vattikkuriya_atippatY` `qavaNY_vatti` `kuRYpAttu_vatti` `qAmaqaq_qAkkal_vatti` `celuqqa_vENtiyaqu` |
| `nErativari/oqqivari.qmz` | deferred tax under Ind AS 12 — `qaRkAlika_vERupAtu` `vERupAttu_vakY` `oqqivarik_kaNakku` `awkIkarikkaqqakka_coqqu` `izappiZ_oqqivari` `ItuceyyalAmA` `oqqivari_mARRam` `vIqa_oppuravu` |
| `qittam/qotarpu.qmz` | the four dependency types and lag — `muZY_Akku` `qotarpu_Akku` `qotarpu_valYyYk_kaNakkitu` `qotarpu_katumYyAZavY` `moqqaq_qAmaqam` `muZZOttawkaL` `qAmaqap_pawku` `curukkakkUtiya_kAlam` |
| `qittam/oppanqa_vakY.qmz` | contract types — `viRpavar_itar` `uRuqi_nilY_lApam` `Ukkak_kattaNam` `muzup_poRuppup_puLLi` `nilY_vilY_Ukkam` `celavutaZ_nilYk_kattaNam` `celavutaZ_Ukkam` `nEramum_poruLum` `mikYc_celaviZ_viLYvu` |
| `qittam/nilYmARRam.qmz` | a lifecycle as data — `nilY_mARRam_Akku` `nilY_varYvu_Akku` `atuqqa_nilYkaL` `mARRam_aZumaqiyA` `iRuqi_nilYyA` `nilYyY_nakarqqu` |
| `qittam/paNi.qmz` | tasks — `paNi_Akku` `paNi_mutinqaqA` `paNi_niluvYyA` `muZZurimY_qaram` `nilYkkAZa_niRYvu` `pUttiya_mARRam_cariyA` `qirattiya_niRYvu` `etYyitta_niRYvu` `peRROr_muZ_varicY` |
| `qittam/attavaNY.qmz` | the network on the calendar — `maNiyilirunqu_nAtkaL` `mIqi_nAtkaL` `nAtkAttiyil_itu` |
| `qittam/nalam.qmz` | project health — `mYlkal_Akku` `mYlkal_vERupAtu` `kazinqa_caqavIqam` `qitta_nalam` |
| `qittam/mARRak_kOrikkY.qmz` | change control — `mARRak_kOrikkY_varYvu` `puqiya_paNikku_aZumaqiyA` |
| `qittam/nilY_aRikkY.qmz` | the status report — `aRikkYk_kAlam` `aRikkY_vEtpALarkaL` |
| `qittam/maRu_attavaNY.qmz` | rescheduling on actuals — `attavaNYkku_amY` `maRu_attavaNYyitu` `quNYc_cALarawkaL` |
| `qittam/nOkkam.qmz` | scope and features — `nOkka_vari_Akku` `amca_viLYvu_Akku` `nOkkaqqYp_payaZpatuqqu` |
| `qittam/pala_qittam.qmz` | the portfolio — `qittac_curukkam` `pala_qitta_nilavaram` `vAtikkYyALar_vAriyAka` |
| `qittam/kattam.qmz` | lifecycle and readiness — `vAzkkYk_kattawkaL` `atuqqa_kattam` `vArppuq_qayArnilY` |
| `qittam/AvaNac_cUzal.qmz` | document contexts — `AvaNa_maqippukaL` `atukkiya_iyalpukaL` `nilY_aRikkYc_cUzal` `cAcaZac_cUzal` |
| `oruwkiNYppu/varYpatam.qmz` | Azure DevOps mapping — `veLi_nilY` `uL_nilY` `muZZurimY_eN` `paNiyuruppati_vakY` `maNiyilirunqu_niRYvu` |
| `oruwkiNYppu/pula_urimY.qmz` | field ownership — `iyalpu_urimYkaL` `urimYyALar` `varavYp_piri` `aZuppavENtiyavY` |
| `oruwkiNYppu/mItci.qmz` | retry and backoff — `mIL_muyalaqqakkaqA` `kAqqiruppu_notikaL` `kYvitalAmA` |
| `oruwkiNYppu/kYrEkY.qmz` | fingerprints — `nilYyAZa_vativam` `kYrEkY` `orumuRYk_kuRi` `kYrEkY_oZRA` |
| `oruwkiNYppu/ottu.qmz` | JSON Patch — `pula_ottu` `qiruqqac_cOqaZY` `peRROr_ottu` `kuRiccoRkaLY_iNY` `paNi_ottukaL` `ottukaL_cariyA` |
| `oruwkiNYppu/viZA.qmz` | WIQL — `viZA_mERkOL` `qEtal_qotakka_nAL` `mARiyavY_viZA` |
| `oruwkiNYppu/varavu.qmz` | inbound — `varavu_mutivu` `kokkic_cIttu_cariyA` `kokki_nikazvYp_pati` |
| `oruwkiNYppu/aZuppu_varicY.qmz` | the outbox — `aZuppu_uruppati_Akku` `varicYyil_uLLaqA` `aZuppaq_qayArAZavY` `aZuppiyaqAkap_paqi` `qOlviyYp_paqi` |
| `oruwkiNYppu/ajUr.qmz` | the REST client — `ajUr_iNYppu_Akku` `paNiyuruppatiyYp_peRu` `paNiyuruppatiyY_uruvAkku` `paNiyuruppatiyYq_qiruqqu` `viZAvY_Ottu` |
| `qayArippu/paqippu.qmz` | versions and support life — `paqippYp_pati` `paqippukaLY_oppitu` `paqippY_uyarqqu` `aqE_qaLamA` `Aqaravu_nilY` |
| `qayArippu/vAkkuRuqi.qmz` | release commitments — `uriya_nAL` `vAkkuRuqi_katanqaqA` `aRivippu_qEvYyA` `aRivippu_qAmaqamA` `qeriviqqaqAkap_paqi` `vAkkuRuqi_eNNikkYkaL` |
| `kAppItu/kAppItu.qmz` | insurance — `muZYmam` `AyiraqqiRku_muZYmam` `carAcari_viqi` `kOral_qIrvu` `kOral_illA_calukY` `niluvYk_kOralkaL` |
| `cuwkam/cuwkam.qmz` | customs and trade — `maqippitaqqakka_maqippu` `cuwkak_kaNakku` `qalYppu_cariyA` `porunqumA` `cellupati_nAtkaL` `vaziccIttu_caripAr` |
| `qaLam/retis.qmz` | Redis — `cEmi` `kAlaqqutaZ_cEmi` `etu` `irukkiRaqA` `nIkku` `oZRu_kUttu` `muZ_cEr` `varicYp_pakuqi` `illYyeZil_iyalpu` |
| `paNam/paNam.qmz` | money — `rUpAy` `kAcu_vativam` `kAcAka` `latcam` `kOti` |
| `paNam/kAcu.qmz` | paise-exact money — `rUpAyum_pYcAvum` `rUpAyAka` `kAcu_urY` `kAcu_kUttu` `vizukkAtu_kAcu` `camamAkap_piri` `vikiqaqqil_piri` |
| `vativam/jEcAZ.qmz` | JSON — `ஜேசான்_ஆக்கு` `ஜேசான்_படி` |
| `vativam/kuRiyAkkam.qmz` | encoding — `aRupaqqunAZku_Akku` `aRupaqqunAZku_pati` `paqiZARu_Akku` `paqiZARu_pati` |
| `vativam/AvaNam.qmz` | documents — `AvaNam_nirappu` `poqiyY_nirappu` `pitiehp_Akku`, and the `Otiti_vativam` / `Oties_vativam` / `tAks_vativam` / `ekseleseks_vativam` shapes |

## JSON is written here, not in the host

A parser needs to build a record whose field names come from the data, and the
VM already allows that: `பொருள்[சாவி] = மதிப்பு` computes the key at runtime.
So `jEcAZ.qmz` is ordinary eTamil, and Layer 0 gains nothing.

```etamil
இறக்கு "nUlakam/vativam/jEcAZ.qmz";

ப = மதிப்பு(ஜேசான்_படி(request_body));
அச்சு ப["qokY"] + 1;                       // a number, not text
பதில் 200, ஜேசான்_ஆக்கு({நிலுவை: 1500});
```

`ஜேசான்_படி` returns `சரி`/`தவறு`, so malformed input is handled rather than
guessed at. Record fields serialize in sorted order, which makes a response
body stable enough to assert on. `\uXXXX` escapes are not decoded.

## What the host provides

Only what cannot be expressed in the language itself:

`நீளம்` `இணை` `வகை` · `சரி` `தவறு` `சரியா` `தவறா` `மதிப்பு` `இயல்பு` ·
`வட்டமிடு` `தரை` `மேல்` · `சொல்லாக்கு` `எண்ணாக்கு` · `மேல்_எழுத்து` `கீழ்_எழுத்து` ·
`இன்று` `இப்போதைய_நொடி` `நாள்_வேறுபாடு` `நாள்_கூட்டு` ·
`கடவுச்சொல்_மறை` `கடவுச்சொல்_சரியா` `சீட்டு_ஆக்கு` `சீட்டு_சரிபார்` ·
`கையொப்பம்` `கையொப்பம்_சரியா` · `வலை_பெறு` `வலை_பதி` `வலை_அனுப்பு` ·
`பைட்டுகள்` `பைட்டுச்_சரம்`

The last nine are bcrypt, JWT, HMAC and HTTP: hashing and signing need bytes,
randomness and a constant-time comparison the language cannot reach, and opening
a socket is a syscall. The last two are the only thing base64 needed: a byte is
not something the language can reach on its own, but once it has an array of
them the encoding is arithmetic, so `kuRiyAkkam.qmz` is ordinary eTamil. Everything above them — who a user is,
which route needs which role — stays in eTamil, and a token's payload crosses
the boundary as JSON text that `jEcAZ.qmz` reads and writes.

Everything in this directory is built from those. Each also answers to a
romanized name, and to an English one written with a leading underscore:
`நீளம்` is also `nILam` and `_length`, `இணை` is also `iNY` and `_append`.
The underscore is part of the name — `length` on its own is not a builtin, it
is a name your program is free to use.

`docs/reference/KEYWORDS.md` is the reference for the language's *keywords*,
which are a different set: none of the builtins above appear in it. The three
forms of each are in `call_builtin` in `etamil_compiler/src/vm/interpreter.rs`.

## Three behaviours worth knowing

**Strings are measured in written letters, not code points.**
`நீளம்("வணக்கம்")` is 5. A Tamil letter is often a consonant plus a vowel
sign or pulli, so counting code points would give 7 and every helper here
would be wrong on Tamil text.

**`"\r\n"` is one letter.** The same rule joins a carriage return to the line
feed after it, so a Windows line ending is a single letter equal to neither
`"\r"` nor `"\n"`. Code that skips line breaks a letter at a time needs a
third case for it: base64 wrapped on Windows was refused until
`vativam/kuRiyAkkam.qmz` got one. A line break typed inside a string literal
never produces it — source saved with CRLF endings is read as LF — so text
with real CRLF comes from a file, the network, or the `"\r\n"` escape.

**A field name is stored exactly as written**, keyword or not: `{வரி: 1000}`
produces the field `வரி`. It used to be filed under the English token name
`Tax`, which anglicised the author's own words; that changed with roadmap item
2. The consequence is that `{வரி: 1}` and `{vari: 1}` are now *different*
fields, so a program should pick one spelling and keep to it.

## A PMO in three folders

A project-management application is mostly rules that every such application
writes again: which statuses count as done, when a project turns amber, which
side of a sync owns a field, how long to wait before retrying. They are split
by what they are about, not by the application that first needed them:

| Folder | What it knows |
|---|---|
| `qittam/` | the project — tasks, the schedule on a real calendar and rescheduling on actuals, health, change control, scope and features, the portfolio, lifecycle readiness, document contexts and the status report, alongside the costing modules already there |
| `oruwkiNYppu/` | Azure DevOps — state and priority mapping, field ownership, the outbox, retries, fingerprints, JSON Patch, WIQL, service hooks and the REST client |
| `qayArippu/` | the product — versions and their support life, and release commitments to customers |

The three meet in two places only. A task's status is held in `natappu_nilY`,
the field `qittam/nilYmARRam.qmz` moves, so the same state machine runs a task,
a change request or an outbox row. And the integration speaks the five task
statuses of `qittam/paNi.qmz`, so a PMO built on `qittam` can sync without a
translation layer of its own. Nothing here asks the clock: today's date and the
current second are arguments, which is what makes every rule testable.

`examples/aluvalakam/` runs one project through all three folders — scope,
plan, charter, rescheduling, health, the status report, a change request,
Azure DevOps and the portfolio — and counts the code it took.

## Worked examples, one per function

Every folder has a `uqavi/` — உதவி, "help" — holding one runnable program for
each function in it, named after the function it demonstrates. 936 of them, and
each one shows the ordinary use together with the cases that are easy to get
wrong: the boundary, the empty input, the failure that is a தவறு rather than a
crash. The reasoning is in English and Tamil, like the library itself.

They are executed rather than admired. Documentation that is not run stops being
true, so a sample that no longer matches its function fails:

```
./scripts/run_samples.sh              # all of them
./scripts/run_samples.sh paNam upi    # only these folders
```

They are kept out of `run_examples.sh` and given their own CI job, because each
costs about a second and the examples gate is on the critical path.

## Import paths

`இறக்கு` looks beside the importing file, then along `ETAMIL_PATH`, then next
to the compiler binary. To use the library from anywhere:

```bash
export ETAMIL_PATH=/path/varY/etamil_compiler
etamil --vm my_program.qmz
```

## Missing, and why

No `map` or `filter`: the language has no first-class functions yet. When
function values arrive, several loops here collapse to one line.

## பிரி and ஒன்றிணை moved to the host

They were written here, like everything else. Both walked the string one
letter at a time, and every read re-segmented the whole string into written
letters, so splitting a document cost O(n²) segmentations — measured at 14
seconds over 8 KB, and 400 KB never finished. They are host builtins now,
along with `மாற்று`, doing one segmentation pass and then a byte search.

A separator still only matches on a letter boundary, so `பிரி("கா", "ா")`
does not cut a letter in half. The pieces are the same pieces; only the cost
differs. A function defined here would shadow a builtin, so they are gone
from `col.qmz` rather than left to delegate.

## Documents are rendered here, not in the host

`.odt`, `.ods`, `.docx` and `.xlsx` are all zip archives of XML. The host
opens and rewrites the archive — `பொதி_படி` and `பொதி_மாற்று` — because a
picture inside one is not text and could not survive being a `சரம்`. What a
template *means* is decided in `AvaNam.qmz`: which placeholder gets which
value, which rows repeat, what has to be escaped.

```etamil
இறக்கு "nUlakam/vativam/AvaNam.qmz";

மதிப்புகள் = [{"குறி": "project.name", "மதிப்பு": "Beak PMO"}];
தொகுதிகள் = [{"பெயர்": "o",
              "pulawkaL": ["no", "objective"],
              "வரிசைகள்": [{"no": "1", "objective": "One source of truth"}]}];

poqiyY_nirappu("charter.odt", "out.odt", Otiti_vativam, மதிப்புகள், தொகுதிகள்);
```

A `வடிவம்` is the whole of the difference between the formats: which entry
holds the text, and what a table row is called there. `{{ name }}` is a value
and `{%tr for x in list %}` … `{%tr endfor %}` repeats the rows between them,
which is the convention the templates already used.

An `.xlsx` keeps its text in a shared table and its rows in the sheet, so a
repeating row there would have to renumber shared-string indexes. Scalars
work; row groups do not, and `ekseleseks_vativam` says so rather than half-doing it.

## Tests are written here too

A library written in eTamil used to be testable only from Rust, or by running
an example and seeing whether it exited 0. Neither says which assertion failed.
`cOqaZY.qmz` is the alternative, and `kaNakkiyal/vari_cOqaZY.qmz` is a suite
using it — fifteen assertions about GST arithmetic, runnable like any program:

```bash
etamil --vm nUlakam/kaNakkiyal/vari_cOqaZY.qmz
```

It exits non-zero when anything fails, so a suite that reports a failure also
fails whatever ran it. The run is threaded through each assertion rather than
kept in a module variable, because a function cannot change a global: assigning
to a name inside a `செயல்` makes a local, and a counter incremented there is
lost on return.

## Banking: the engine here, the figures in a table

`vawki/` holds interest, loans and asset classification. Not one regulatory
number is in any of them.

Interest and instalments are arithmetic, so those modules take a rate as an
argument and hold none. `அடுக்கு` raises a base by repeated multiplication
rather than borrowing a floating-point `pow`: every number here is a
fixed-point decimal precisely so that money does not drift, and a float at the
step that compounds would put the drift back.

The amortisation schedule closes exactly. An instalment is rounded to the
paisa and paid two hundred and forty times, so the rounded parts do not sum to
the loan; the last row absorbs the difference. A schedule ending four paise
overdrawn is not a rounding detail, it is an account that will not close.

Classification is different, because the day counts and provisioning
percentages are set by circular and amended. They live in
`vawki/coqqu_viqimuRY.sql`, effective-dated, so that a review run against last
year's rules still produces last year's answer — and so that an amendment is a
new row rather than an edit. **The figures shipped there are placeholders and
are marked as such.** `caripArkkappatAqavY` lists any still marked that way, so
a program can refuse to report a number nobody has vouched for.

An account no rule covers is refused rather than called standard. Standard
provisions least, and that is the one direction a provisioning error must
never go.

## Fabric, without gRPC

Fabric's peer Gateway speaks gRPC, which eTamil does not. `cawkili/fabric.qmz`
talks to a REST gateway instead — Firefly is one, and Hyperledger's own
`fabric-rest-sample` is a reference for writing one. The alternative was months
of HTTP/2 and protobuf to reach the same ledger.

Gateways disagree about their paths, so paths are configuration rather than
something baked in. Two operations, and the difference between them is the
whole of Fabric: `maqippitu` asks a peer and changes nothing, `camarppi`
proposes, endorses, orders and commits.

`mOqalA` is the part worth having. Two transactions that read the same key and
both write it cannot both commit: the second is rejected at validation with
`MVCC_READ_CONFLICT`, *after* endorsement and ordering have already succeeded.
It means "someone got there first", not "this was wrong", and it is the one
Fabric error worth retrying. `mINtum_camarppi` retries that and nothing
else — retrying a chaincode refusal turns one rejection into several.

`gateway.py` beside the module is a mock that answers the way a gateway does,
including failing the first write to a contended key. The suite runs against it
when `ETAMIL_FABRIC` names one and skips cleanly when it does not.

## UPI: the public part, and the part that is not

A VPA and the `upi://` link are specified and checkable without anyone's
permission — a QR sticker in a shop is that link and nothing else.
`upi/vilAcam.qmz` builds and checks them, including the two things that catch
people: an amount with more than two decimal places is not money UPI takes,
and a decimal normalises `249.50` to `249.5` when some PSPs hold you to both
places.

**Moving money is not public.** That needs a payment service provider or bank
to sponsor you and NPCI to certify you, and no library substitutes for either.
What is here is everything up to the moment a request leaves for your PSP —
and the mutual TLS and ECDSA signing it will ask for already exist.

`upi/nilYmY.qmz` exists for one rule:

> **PENDING IS NOT FAILURE.**

A request that has not answered may still succeed — the payer's bank may be
slow, the switch may be retrying, the answer may arrive in an hour. Treating
that as failure is how a merchant refunds a payment that then lands, or charges
a customer twice. It is the most common way a UPI integration loses money,
because the wrong behaviour is the one that feels safe.

So two questions are asked separately. `paNam_vanqaqA` — may I ship? Only a
settled success says yes. `caripArkkavA` — must I ask again? Anything unsettled
says yes, *including a state nobody recognises*. And `nakarvu_cariyA` refuses to
let a late or duplicated callback rewrite a settled payment: a success does not
become a failure because a later poll was confused.

## ULI is not here

The Unified Lending Interface is access-controlled, and its interface is not
published in a form anyone outside can build against. Writing a client for it
from guesswork would produce something that looks finished and works against
nothing. When you have the specification through an authorised channel, the
pieces it needs — mutual TLS, ECDSA signing, JSON, a state machine — are all
in place.

## Depreciation, payroll, and where the rates live

Three things worth knowing before using these.

**A schedule closes exactly.** A depreciation charge rounded to the paisa and
taken five times need not equal what is to be written off; the last year takes
the remainder. An asset left with eight paise on the books never closes, the
same way a loan does not.

**A ceiling and an eligibility limit are not the same thing.** Provident fund
contributes on wages *up to* a ceiling. Employees' state insurance contributes
nothing at all above its limit — not a share of the limit. Treating one like
the other takes a deduction from someone who owes none, and the test says so.

**Slabs are marginal.** `patinilY_vari` applies each band's rate only to the part
of the amount inside it. Applying the top rate to the whole amount is what "I
moved up a bracket and took home less" describes, and it is simply wrong. One
engine serves income tax, professional tax and anything else stated in bands —
including bands that carry a flat amount rather than a rate, which is how
professional tax usually reads.

### The rate tables

`vari.qmz` computes a tax once you know the rate. `vari_vikiqam.qmz` is where
the rate comes from, and holds none: GST by HSN, TDS by section, income tax and
professional tax as slabs, VAT where it survives — one effective-dated table,
described in `vari_vikiqam.sql`.

**Every function takes the date it is being asked about, and none defaults it
to today.** A return for last quarter is computed on the rates in force last
quarter; a rate looked up "as of now" quietly rewrites what was filed. A state
rule beats an all-India one, because that is what a state rule is for.

**No rate is seeded. Not one.** What ships is the shape, and the 36 states and
union territories with their GST codes — marked for checking, because a wrong
state code files a return in the wrong state. A missing rate answers a `தவறு`
rather than zero: a rate of nothing and no rate at all are different, and
returning zero for the second understates a liability without saying so.

## Redis is a command, not a query

The roadmap said Redis needed a design before an implementation, because it
does not fit a trait shaped as `execute(sql)` / `query(sql)`. It does not, and
forcing it there would have been the wrong answer: Redis is a command and a
reply, not a query language.

So the host gives exactly one thing — `ரெடிஸ்_கட்டளை(command, arguments)` —
and every Redis command works through it, including ones invented after it was
written. `qaLam/retis.qmz` wraps the handful anybody types.

RESP is implemented in the compiler rather than taken from a crate, for the
same reason the HTTP router was: the protocol is small and a dependency
carrying an async runtime to send `*2
$3
GET
$1
k
`
down a socket is a poor trade.

Two things it gets right that are easy to get wrong. **Arguments are
length-prefixed**, so a value containing CRLF is bytes rather than a second
command — joining arguments with spaces is how command injection works, and it
is not reachable through this. And **a missing key is nil, not `""`**: for a
cache, "absent" and "present and empty" are different questions, and
`வகை(x) == "nil"` tells them apart.

A connection is not shared between requests. Redis keeps state on one — MULTI,
WATCH, SUBSCRIBE — so two requests sharing a connection would interleave a
transaction the way two sharing a SQL connection do. The fix is an exclusive
lease, which the SQL side has and this does not yet.

`retis_pOli.py` is a small mock Redis, so the suite runs on a machine with none
installed.

## Insurance: the average clause

`kAppItu/` is policy, premium and claim. Most of it is small arithmetic. One
part is not, and it is the reason the module exists.

When a property is insured for less than it is worth, the insurer pays only the
proportion that was insured — **even for a partial loss well inside the sum
insured**. A building worth fifty lakh insured for twenty-five is insured for
half its value, so a five-lakh loss pays two and a half lakh, not five.
Policyholders find this surprising, and an implementation that pays the full
partial loss overpays every under-insured claim.

The order of a settlement is also not interchangeable: average on the whole
loss, *then* the excess, then co-payment, then any sub-limit, and the sum
insured as a ceiling throughout. Taking the excess off before averaging pays
more than the policy promises, and a test asserts the two differ.

`kOral_qIrvu` answers a record rather than a number, so a settlement letter can
show how it got there — which is the first thing a policyholder disputing it
will ask.

## Customs: the cascade

`cuwkam/` centres on the order duties are applied in, because that is what
implementations get wrong.

Basic duty is on the assessable value. The surcharge is on **the duty**, not on
the value. And IGST is on the value **plus** the duty and the surcharge. On a
one-lakh consignment at ten per cent duty, computing IGST on the assessable
value instead understates the tax by ₹2,247.30 — and by more the higher the
duty rate. The suite asserts that figure, so the mistake cannot be
reintroduced quietly.

The surcharge is the step most often written against the wrong base, and on the
worked example ten per cent of the value happens to equal the basic duty
exactly — which is why the error is easy to make and hard to spot.

Assessable value is cost, insurance and freight: duty is on the goods delivered
to the border, not on the invoice. An importer computing duty on the invoice
alone underpays on every consignment that had to be shipped.

E-way bill validity **rounds up**. A single kilometre past a distance band earns
the extra day, because rounding down expires a bill while the lorry is still
moving. And `vaziccIttu_caripAr` answers the list of what is missing rather
than a yes or no: the useful answer to "is this valid" is "no, and here is what
to fix", especially with a lorry waiting.

`jiesti_eN_cariyA` checks the **shape** of a GSTIN and says so. The check digit
is a published algorithm and worth adding; claiming to validate a GSTIN without
it would be the more dangerous half-measure.
