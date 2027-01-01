# verified-judge-kr

[legalize-kr](https://github.com/legalize-kr/legalize-kr)의 한국 법령을 Lean 4로 형식화하고, [precedent-kr](https://github.com/legalize-kr/precedent-kr)의 판례로 의미론을 검증한다.

![진행 현황](docs/metrics.svg)

## 동작 방식

영역마다 판결문 문장에서 명제를 옮기고, 법원의 결론을 그 명제와 법령 규칙에서 theorem으로 끌어낸다. 자세한 것은 [옮기는 규칙](docs/ledger_guide.md)과 첫 영역인 [cit52](docs/cit52/README.md)를 본다.

1. `scripts/ledger/prepare.py`가 판결문(precedent-kr)의 모든 문장을 잘라 대장(`docs/<영역>/ledger/<사건번호>.json`)을 만든다.
2. 영역의 어휘(`World`)와 규칙을 `Rules.lean`과 `docs/<영역>/rules.json`에 쓴다. 조문 원문은 싣지 않고 참조만 둔다.
3. 에이전트가 문장을 분류하고, 쟁점마다 법원이 인정한 사실 구절은 `Findings`, 원자 사실로 풀지 못한 법원의 평가적 판단은 `Assessments`로 옮긴다. 명제마다 문장 번호와 원문 구절을 단다. 다른 에이전트가 검토한다.
4. `scripts/ledger/build.py`가 대장을 검사하고(구절이 그 문장의 부분 문자열인지, 인정사실에 평가·규칙 술어가 없는지 등. 원문 저장소가 있으면 문장도 다시 대조) 판결마다 Lean 파일을 만든다.
5. 끌어낼 수 있으면 `holding` theorem을 두고, 아니면 미증명으로 남기고 종류와 이유를 적는다.
6. `scripts/ledger/summary.py`가 영역별로 집계하고, `lake build`가 증명을 확인한다. 전역 `axiom`은 없다. 판례마다 가정을 만족하는 모델(`consistent`)을 보이고, `#assert_no_extra_axioms`가 빌드 때 공리를 검사한다.

증명 가운데에는 `Assessments`, 곧 법원의 판단을 전제로 받아야 성립하는 것이 있다. 아래 표의 "증명됨"은 이것을 포함한 수이고, 판단 전제 없이 증명한 수를 따로 적는다. "튼튼함"은 판단 전제가 없고, 규칙의 근거가 그 판결과 독립하며, 목표가 결론과 맞는 증명만 센다([점검 결과](docs/proof_strength_2027-01.md)).

## 현재 수치

2027-01-01 현재 <!-- stats:areas -->90<!-- /stats:areas -->개 영역이다. <!-- stats:moved -->61<!-- /stats:moved -->개는 옛 구조(판례마다 한 줄 `by decide`)에서 옮겼고, <!-- stats:new -->29<!-- /stats:new -->개는 처음부터 이 구조로 만든 비세법 영역이다. 명제는 에이전트가 옮겼고 **사람 검토 전**이며, 수치는 모두 **사후 검증**이다.

<!-- stats:table -->
| 세트 | 쟁점 | 옛 재현 | 새 구조: 증명됨 | 튼튼함 | 판단 전제 없이 | 받은 판단 전제 수 |
|---|---:|---:|---:|---:|---:|---:|
| 보정용 | 3,119 | 1,775 | 1,263 | 390 | 925 | 484 |
| 검증용 | 2,236 | 909 | 772 | 227 | 580 | 282 |
| hold-out | 2,116 | 1,317 | 813 | 388 | 639 | 231 |
| 1세대1주택 별도 세트 | 94 | 74 | 53 | 22 | 44 | 10 |
| 이전(transfer) 시험 | 27 | 25 | 6 | 0 | 1 | 5 |
| 합계 | 7,592 | 4,100 | 2,907 | 1,027 | 2,189 | 1,012 |
| └ 옮긴 61개 영역 | 4,753 | 4,100 | 2,026 | 661 | 1,392 | 903 |
| └ 새 29개 영역 | 2,839 | — | 881 | 366 | 797 | 109 |
<!-- /stats:table -->

<!-- stats:note -->
증명됨 2,907건 중 약점이 없는 "튼튼함"은 1,027건이다. 나머지 1,880건의 약점(겹칠 수 있다): 독립한 근거가 없는 법리에 기댐 1,123건, 결론보다 약한 목표 374건, 법원의 판단을 전제로 씀 716건. 등급은 Lean 증명 항이 실제로 쓰는 전제와 규칙의 근거 기록에서 계산하고 CI가 다시 확인한다([기준](docs/ledger_guide.md#증명의-강도)). 미증명은 4,685건이다. 옛 재현은 옮긴 61개 영역(4,753쟁점)에만 있는 수다.
<!-- /stats:note -->

영역·세트별 수치는 [진행표](docs/ledger_progress.md)에, 옛 구조의 결과와 조문 커버리지는 [전체 검증 결과](docs/results.md)에 있다.

## 영역

<!-- stats:list -->
**세법 54개**

- 법인세(9): [법인세법 제52조·시행령 제87조·제88조·제89조](docs/cit52/README.md) · [손익 귀속시기](docs/cit40/README.md) · [법인세 손금](docs/cit19/README.md) · [접대비(기업업무추진비)·기부금 손금불산입](docs/cit25/README.md) · [지급이자 손금불산입: 업무무관 자산·업무무관 가지급금](docs/cit28/README.md) · [대손금·대손충당금](docs/cit34/README.md) · [법인의 자산 취득가액](docs/cit41/README.md) · [소득처분](docs/cit67/README.md) · [외국법인·비거주자 국내원천소득](docs/cit93/README.md)
- 소득세(13): [양도소득세 세율 구분의 적용](docs/pit104/README.md) · [양도·취득의 시기](docs/pit98/README.md) · [자경농지 양도소득세 비과세·감면](docs/farm69/README.md) · [1세대1주택 양도소득세 비과세](docs/pit_onehouse/README.md) · [양도가액·취득가액 산정 기준: 실지거래가액과 기준시가](docs/pit96/README.md) · [배당소득과 의제배당](docs/pit17/README.md) · [추계과세의 요건과 방법](docs/pit80/README.md) · [소득세법상 부당행위계산 부인](docs/pit101/README.md) · [양도소득세의 '양도' 해당 여부](docs/pit88/README.md) · [양도소득 과세대상 자산](docs/pit94/README.md) · [소득세 총수입금액·필요경비 귀속연도](docs/pit39/README.md) · [원천징수의무: 대상 소득, 지급자, 지급(의제)](docs/pit127/README.md) · [소득 구분: 사업·근로·기타소득](docs/pit20/README.md)
- 국세기본·조세소송(12): [국세 부과제척기간](docs/nts26/README.md) · [국세 경정청구](docs/nts45/README.md) · [조세 불복 전심절차·청구기간·제소기간](docs/nts55/README.md) · [출자자·사업양수인의 제2차 납세의무](docs/nts39/README.md) · [납세고지의 방식과 하자](docs/ntc9/README.md) · [납세의무의 성립·확정과 경정의 효력](docs/nts22/README.md) · [가산세 부과 요건: 의무 위반, 부정행위 중가산세, 고지서 구분 기재](docs/nts47/README.md) · [가산세 감면: 정당한 사유](docs/nts48/README.md) · [세무조사 절차·과세전적부심사](docs/nts81/README.md) · [조세소송의 대상: 처분성·대상적격](docs/adm19/README.md) · [실질과세](docs/nts14/README.md) · [신의성실원칙·비과세관행·소급과세 금지](docs/nts15/README.md)
- 지방세(6): [대도시 내 법인 부동산 취득 중과](docs/metro13/README.md) · [사치성 재산 중과](docs/lux13/README.md) · [취득세 과세표준](docs/acq10/README.md) · [취득세 납세의무 성립](docs/acq7/README.md) · [토지 과세대상 구분: 종합합산·별도합산·분리과세](docs/ltx106/README.md) · [재산세 납세의무자](docs/prop107/README.md)
- 상속·증여세(8): [명의신탁재산 증여의제](docs/gift45/README.md) · [상속·증여재산 평가: 시가와 보충적 평가방법](docs/inh60/README.md) · [상속세 과세가액](docs/inh13/README.md) · [저가양수·고가양도에 따른 이익의 증여](docs/gift35/README.md) · [자본거래 등에 따른 이익의 증여](docs/gift38/README.md) · [배우자 등 양도 증여추정·재산취득자금 증여추정](docs/gift44/README.md) · [공익법인 출연재산의 과세가액 불산입과 사후관리](docs/gift48/README.md) · [증여세 과세대상: 증여의 범위](docs/gift2/README.md)
- 부가가치세(6): [부가가치세 매입세액 공제](docs/vat17/README.md) · [부가가치세 영세율](docs/vat21/README.md) · [부가가치세 면세](docs/vat26/README.md) · [부가가치세 과세표준·공급가액](docs/vat29/README.md) · [부가가치세 납세의무자·사업자](docs/vat3/README.md) · [부가가치세 재화의 공급 해당 여부](docs/vat6/README.md)

**비세법 36개**

- 형사(7): [음주운전·음주측정거부](docs/dui44/README.md) · [교통사고처리 특례: 반의사불벌·보험 특례와 배제 사유](docs/traffic3/README.md) · [명예훼손·모욕](docs/defamation/README.md) · [이득액·수뢰액·연간 포탈세액 가중처벌](docs/agg3/README.md) · [부정수표 단속법 제2조~제5조](docs/badcheck2/README.md) · [몰수·추징](docs/confisc48/README.md) · [면소·공소기각·일사부재리](docs/jeop326/README.md)
- 민사·상사(14): [불법행위 손해배상청구권 소멸시효](docs/tort766/README.md) · [주택임대차 대항력·우선변제권·소액임차인 최우선변제](docs/lease3/README.md) · [공인중개사 보수·책임](docs/broker33/README.md) · [공유물의 관리·분할](docs/coown265/README.md) · [신주발행무효·합병·분할](docs/corpnull429/README.md) · [보증 방식·보증인 보호](docs/guar428/README.md) · [근저당 확정과 피담보채권의 범위](docs/mort360/README.md) · [친생부인·인지청구·혼인취소 기간](docs/parent847/README.md) · [가압류·가처분의 취소와 집행기간](docs/prov288/README.md) · [회생채권 신고·실권](docs/rehab152/README.md) · [임대주택 분양전환](docs/rent21/README.md) · [매도인·수급인의 담보책임 기간](docs/sale573/README.md) · [압류금지채권·전부명령](docs/seiz246/README.md) · [주주총회의 소집·결의와 하자, 이사의 해임·보수](docs/shmeet376/README.md)
- 노동(5): [금품 청산](docs/wage36/README.md) · [단체협약·쟁의 절차](docs/cba32/README.md) · [고용보험 급여와 부정수급 제재](docs/empins70/README.md) · [최저임금](docs/minwage6/README.md) · [연장근로수당·통상임금·연차](docs/overt56/README.md)
- 지식재산(2): [저작권 침해](docs/copyright/README.md) · [디자인 신규성·무효](docs/design33/README.md)
- 행정(8): [행정심판 청구기간·재청구 금지·송달](docs/admappeal27/README.md) · [처분의 사전통지·청문·의견제출·이유 제시·문서 방식](docs/admproc21/README.md) · [개발부담금·학교용지부담금](docs/devcharge5/README.md) · [의료인 자격정지·면허취소](docs/med66/README.md) · [병역 소집·이탈·면제 연령](docs/mil88/README.md) · [공무원연금 감액·재직기간 합산·급여 시효](docs/opens65/README.md) · [도시계획시설 실효·매수청구·시행자·실시계획·수용, 개발행위허가 대상](docs/plan48/README.md) · [국유재산 변상금·대부료](docs/stateprop72/README.md)
<!-- /stats:list -->

## 빌드

```sh
lake build
```

Lean 4 core만 사용한다(Mathlib 없음). 판례 파일은 `python3 scripts/ledger/build.py <영역> <사건번호>`로 대장에서 다시 만든다.

clone 뒤 `git config core.hooksPath .githooks`를 한 번 실행한다. 그러면 대장을 커밋할 때 집계·`docs/metrics.svg`·이 README와 `docs/results.md`의 수치를 다시 계산해 같은 커밋에 넣는다. 손으로 만들 때는 `python3 scripts/update_stats.py`를 쓴다(충돌 없는 `cherry-pick`과 `rebase`(`--continue` 포함)는 커밋을 고치지 못해, 수가 어긋나면 돌리라고 알리기만 한다). 수치가 바뀌는 `git merge`는 한 번 멈춘다. `git commit`으로 마친다.

## 더 보기

- [전체 검증 결과 · 한계 · 집계 기준](docs/results.md)
- [2차 확대(batch2) 차단벽 검증 절차](docs/batch2/protocol.md)
- [판례 사실관계 TSV 전수 검토(2026-12-21)](docs/tsv_review_2026-12-21.md)
- [설계 결정과 남은 과제](docs/handoff.md)
