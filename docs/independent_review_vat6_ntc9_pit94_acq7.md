# 독립 검토: vat6, ntc9, pit94, acq7 (기준 `b40d4906`, 앞 작업 `8dc71081..b40d4906`)

에이전트가 검토했고 사람의 검토는 거치지 않았다.

## 결과

- 앞 작업의 규칙 변경 5건은 틀린 것을 찾지 못했다(아래 1).
- 다툰 예외가 빠진 증명 7건을 고쳤다. 규칙 2건(ntc9 `originalVoid`, acq7 `stateAcquirer`), 목표만 5건.
- 내려간 증명은 없다. 증명 수는 전후 같다: vat6 29/119, ntc9 30/52, pit94 5/18, acq7 53/117.
- 새로 더한 판단 전제(5개 쟁점)는 모두 다툼에 대한 법원의 판단이라 "표시" 대상이다. 그런 전제를 증명으로 셀지는 레포 주인이 정한다. vat6 2건은 날짜 사실만 더했다.

## 1. 규칙 변경 (8dc71081..b40d4906)

법령은 legalize-kr 이력에서 해당 날짜 직전 커밋의 문언을 보았다. 부칙·적용례는 이번에 대조하지 않았다(확인 못 함). 새 `stateAcquirer`의 근거 조문은 1993·2004년 초 문언만 보았다.

| # | 변경 | 판정 | 근거 |
|---|---|---|---|
| 1 | ntc9 `Omitted`/`Defective` 분리 | 맞음 | 치유는 판례 법리(2008두5773 s16, 92누13981 s9, 2010두12347 s56). 국세징수법 제9조①(1987, 2007년 말 문언)은 기재사항만 정하고 치유를 두지 않으며 `coreItems`와 같다. 치유를 다툰 판결에서 놓친 것은 원문에서 못 찾았다. "치유 주장이 없으면 치유 없음"은 두지 않았고 사람이 정할 것 |
| 2 | vat6 `identityKept` 갈래 | 맞음(평가 갈래를 둘지는 사람) | 시행령 제17조②(1996년 말)의 "모든 권리와 의무의 포괄 승계"와 2006두17895 s7의 동일성 법리. 결론과 거의 겹치지만 이것으로 선 증명은 없다(2006두17895, 97누3224는 전제로 받고도 미증명). 이 갈래와 `NotBusinessTransfer`가 같은 세계에서 함께 설 수 있다(`identityKept`와 `transfereeSameBusiness = some false`). 이 조합을 적은 판결은 없다 |
| 3 | vat6 `ClosureSupply`에 `¬ CausedBeforeClosure` | 맞음 | 시행령 제21조① 단서(1987, 1992년 말 문언 확인), 2005두10453 s7("계약 등 법률상의 원인이 폐업 전에 발생"). 90누4785에 뒤 법리를 쓰는 것은 사람이 정할 것 |
| 4 | pit94 `Taxable`에 `¬ BusinessExcluded`, `LandItem` | 맞음 | 소득세법 제20조①(1993년 말: 부동산업 소득은 사업소득)·제23조①, 97누17674 법리. 긍정 `Taxable` 증명은 없다. `AccessoriesTaxable`은 사업소득을 안 본다(남은 공백, 쓰는 98두20018-3은 다투지 않음) |
| 5 | acq7 상속에 `decedentOwned` | 맞음 | 지방세법 제105조⑨ "상속받는 과세물건"(1995년 말 문언에 있음, 1995-01-06 문언에는 없음). 1994년까지의 상속은 비과세라 결론에 영향 없음. 1995년 중 ⑨ 신설 전 구간의 문언 근거는 확인 못 함(대장에 그 구간으로 확인된 사건은 없으나 상속일이 적히지 않은 사건이 있다). 명의신탁 무효에서 이 값을 끌어내는 규칙은 없다 |

## 2. 앞 작업이 바꾼 증명

목표가 약해진 15건(바뀐 목표가 쟁점에 답하는가, weak_goals 표시, 놓친 치유):

- ntc9 2000두3078-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 2000두6237-5 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. s19는 다른 소득을 더해도 치유되지 않는다는 판단(놓친 치유 아님).
- ntc9 2000두7957-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 2001두1543-2 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. s15는 산출근거를 알았어도 치유되지 않는다는 판단.
- ntc9 2004두13837-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 84누116-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. s28·s29는 뒤 보완통지로 치유되지 않는다는 판단.
- ntc9 85누56-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 86누673-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 87누545-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 88누7996-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 90누4198-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 93누3387-2 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 97누7233-2 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- ntc9 98두19650-1 `Defective` → `Omitted`: 유지. 흠이 있다는 데까지만 답하고(위법 결론 전부는 아님) `weak_goals`에 있다. 원문에서 치유·보완·추완·보정 문장 0개.
- pit94 2011두23016-1: `LandItem`은 쟁점(토지 양도소득에 드는가)에 답하고 `weak_goals`에 있다. 사업소득은 다투지 않았다. 유지.

목표 이름·꼴만 바뀐 증명(약해진 것이 아님):

- ntc9 2014두44434-2 `Defective ∧ NotInPrior .separation` → `Defective`: 새 `Defective`가 `NotInPrior`를 포함한다. 유지.
- pit94 2005두5369-1 `RightCharge` → `RightItem`: 이름 변경. 유지.
- pit94 2013두10519-1 `LandCharge` → `LandItem`: 이름 변경. 유지.

`rules.json`의 변경은 위 규칙의 새 이름·목표·평가 술어와 법리·조문 출처 추가다.

전제를 더해 유지한 것:

- ntc9 2005두5505-1: 인용 구절은 보완 서면을 교부했다고 볼 자료가 없다는 것까지다. 유지(표시).
- ntc9 98두10738-1: 계산명세서 누락 판단까지다. 유지(표시).
- ntc9 2010두12347-2: 보완·치유되었다고 볼 사정이 없다는 것까지다. 유지(표시).
- vat6 90누1960-1: 구절은 경락일(폐업 뒤)을 말한다. 경락을 "계약 등 법률상 원인"으로 본 것은 해석이고, 원고의 "폐업 전 경매 개시" 주장에는 법원이 "달리 볼 수 없다"고 했다. `heldAtClosure`는 사람이 정할 것. 유지(표시).
- acq7 2005두9491-1: "과세대상 부동산의 소유자인 피상속인"만 말한다. 유지.
- acq7 2015두52296-1: "완전한 소유권을 취득하였고"만 말한다(수긍된 원심). 유지(표시).

새 증명:

- vat6 90누4785-2 `¬ ClosureSupply`: 계약 9. 2., 폐업 9. 18.의 사실만 쓴다. 결론은 맞지만 판결의 이유는 아니고 뒤 법리다. 사람이 정할 것, 상태 유지.
- vat6 95누12132-2 `¬ ClosureSupply`: 계약일·폐업일 사실만 쓴다. 맞음. `heldAtClosure`의 뜻과 무관하다.
- acq7 2015두52296-3 `¬ Liable`: a1은 소유자가 교회이고 피상속인은 명의수탁자라는 것까지다. 순환 표시가 있다. 유지(표시).

## 사람이 정할 것

- 새 판단 전제를 더한 5개 쟁점(2002두9971-1, 96누17486-1, 98두14228-1, 94누910-2, 2017두67810-1): 다툰 요건을 법원 판단으로 채운 증명을 셀지. 세는 쪽: 가이드는 대법원이 수긍한 평가를 assessments로 받는 것을 허용한다. 안 세는 쪽: 전제가 결론과 거의 겹친다(특히 96누17486의 `¬ stateAcquirer`).
- 90누7104-1: 앞 작업 기록 그대로. 과세 아님(매매업자 아님) 대 과세(제6조①, 91누6221).
- 95누12132 `heldAtClosure`의 뜻: 물리적 보유(명도가 폐업 뒤) 대 공급 여부(폐업 전 공급분은 잔존재화 아님).
- ntc9 "치유 주장 없으면 치유 없음": 규칙으로 두면 `Omitted` 14건이 `Defective`가 될 수 있으나, 판결이 말하지 않은 것을 닫는 가정이다.
- 90누4785에 뒤 판례 법리를 쓰는 것: 조문(제21조① 단서)은 당시에 있었다 대 그 해석을 명시한 판결은 2005년이다.
- 95누8225의 `closedOn`을 폐업신고일로 적은 것, 2002두8800처럼 "폐업하지 않았다"를 적을 어휘를 둘 것인지.

## 3. 증명 117건의 다툰 예외 점검

원문 파일 전체를 읽고 판정했다. "표시"는 다툰 요건을 법원의 판단 전제로 채웠거나 애매해 상태를 둔 것, "기록"은 다투었으나 이 쟁점 밖이거나 규칙에 없는 것이다.

### vat6 (29건)

- 2002두8800-1 `Supplied w ∧ NotBusinessTransfer w`: 폐업 항변(상고이유 제5점, "임대차 존속으로 폐업 아님")은 목표에 없음. 별개 상고이유이고 이 쟁점 결론(s10)은 사업양도라 유지(기록). "폐업하지 않음"은 폐업일이 없어 적을 수 없음
- 2004두10593-1 `Supplied w ∧ NotBusinessTransfer w`: 간이과세자 양수 괄호의 위헌·적용 시점 다툼. NotBusinessTransfer의 날짜 갈래가 다룸. 유지
- 2005두10453-1 `Supplied w ∧ CausedBeforeClosure w`: 폐업 시 잔존재화라는 상고이유. 목표의 CausedBeforeClosure가 답함. 유지
- 2006두14773-1 `Supplied w`: 사업폐지 목적이라 과세 아니라는 다툼. 공급 규칙에 목적 예외가 없음(법리와 같음). 유지
- 2006두2459-1 `Supplied w ∧ CausedBeforeClosure w`: 폐업 시 잔존재화·잔존가액 다툼이 목표에 없었음. **고침**: ∧ CausedBeforeClosure (계약 10.30, 폐업 11.30)
- 2010두23170-1 `¬ SelfSupply w`: 반출 재화의 비과세사업 사용 여부가 다툼. 자가공급 부정 목표(약한 목표)가 답함. 유지
- 2012두22485-1 `¬ Supplied w`: 공급자가 위탁자라는 상고이유. 수탁자 처분 법리(날짜 가정)가 답함. 유지
- 2014두1956-2 `Supplied w`: 공급의제 뒤 재판매는 별도 거래가 아니라는 다툼. Supplied에 그런 예외가 없음(법원과 같음). 유지
- 2014두47099-1 `¬ Supplied w`: 담보 목적 신탁의 우선수익자 공급 여부. 원인(trustForCreditor)으로 답함. 유지
- 2014두6111-1 `¬ Supplied w`: 채무 갈음 신탁의 공급 여부. 원인으로 답함. 유지
- 2018두33005-4 `¬ Supplied w`: 공급자가 위탁자 겸 수익자라는 원심. 처분자(수탁자)로 답함. 유지
- 83누335-1 `¬ Supplied w`: 인도받지 못했다는 것이 핵심. 인도 원인의 부정으로 답함. 유지
- 85누416-1 `Supplied w`: 빌린 원자재 반환이 공급인지. loanReturn 원인이 답함. 유지
- 85누517-1 `Supplied w ∧ NotBusinessTransfer w`: 무상공급·임대업 폐지·포괄승계 주장. 승계는 NotBusinessTransfer, 무상·폐지는 원심 사실과 달라 배척(s10 "사업폐지전에"). 폐업일 인정 문장이 없어 목표를 넓히지 않음. 유지
- 89누4574-1 `Supplied w`: 건물 양도의 공급 여부. 사업양도 다툼은 89누4574-2(미증명)로 분리돼 있음. 유지
- 90누1960-1 `ClosureSupply w`: 폐업 전 경매 개시·경락대금 주장. 계약 등 원인일을 경락일로 적어 다룸(아래 전제 검토). 유지(표시)
- 90누3157-1 `¬ Supplied w`: 임의 소비로 공급이 된다는 주장. 원자재 제공 원인으로 답함. 유지
- 90누4785-2 `¬ ClosureSupply w`: 폐업 후 잔존재화인지. 계약일이 폐업일 전이라는 것으로 답함(뒤 법리, 사람이 정할 것). 유지(표시)
- 90누6873-1 `Supplied w`: 거래징수를 못 해 과세 불가라는 원심. 징수 여부는 공급 요건이 아님(규칙과 같음). 유지
- 91누13229-3 `¬ SelfSupply w`: 판매목적 반출이라는 피고 주장. 원료 반출이 자가공급이 아님(약한 목표). 유지
- 91누6221-1 `Supplied w`: 사업폐지·잔존재화 원심 판단. 사업양도·폐업 후 양도 여부는 환송심 몫으로 남김(s18). 쟁점은 Supplied뿐. 유지(약한 목표)
- 92누8323-1 `Supplied w`: 청산 목적 공급은 과세 아니라는 원심. 목적 예외 없음. 유지(약한 목표)
- 94누149-3 `SelfSupply w`: 원고 주장(증거능력·안분계산)은 자가공급 요건의 예외가 아님. 유지
- 94누15424-1 `Supplied w`: 청산 목적·폐업 동시 양도라는 원심. "그 전에 폐지한 바 없다면"은 가정형이라 폐업일을 적지 않음. 유지(약한 목표)
- 95누12132-1 `Supplied w ∧ OpenAtSupply w`: 폐지 목적 공급은 과세 아니라는 주장. 목표의 OpenAtSupply가 폐업 시점을 다룸. 유지
- 95누12132-2 `¬ ClosureSupply w`: 잔존재화인지. 계약일 ≤ 폐업일로 답함. 유지
- 95누8225-1 `Supplied w ∧ CausedBeforeClosure w`: 폐업 시 잔존재화·사업폐지 목적 다툼이 목표에 없었음. **고침**: ∧ CausedBeforeClosure (계약 10.14, 폐업신고 12.23). closedOn은 신고일(표시)
- 96누5063-1 `¬ BusinessGift w`: 사업상 증여인지. 대가 포함·손금산입이 규칙에 있음. 유지
- 99두9247-1 `¬ Supplied w`: 원자재 제공이 공급인지. 원인으로 답함. 유지

### ntc9 (30건)

- 2000두3078-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 2000두406-3 `Stated w`: 기재 누락 주장을 배척. Stated가 답함(내부 결의서 주장은 기재사항 아님). 유지
- 2000두6237-5 `Omitted w`: 다른 소득을 더하면 세액이 넘으므로 치유된다는 주장은 배척. 앞 서면 치유가 아니어서 규칙에 없음. Omitted(weak). 유지
- 2000두7957-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 2001두11014-1 `BasisByTotals w`: 근거법령·경위 미기재 주장. BasisByTotals 법리. 유지(약한 목표)
- 2001두1543-2 `Omitted w`: 원고가 신고해 세율을 알았으니 적법하다는 원심은 파기. 앞 서면 치유 아님. Omitted(weak). 유지
- 2002두9971-1 `NotDisputable w`: 당초 처분의 하자가 당연무효라는 상고이유가 목표·규칙에 없었음. **고침**: originalVoid 요건
- 2004두13837-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 2005두5505-1 `Defective w`: 결의서 첨부·사전 서면 치유 여부. a(NotInPrior)가 법원 인정대로. 유지(표시)
- 2007두16493-2 `NotInherited w`: 당초 하자가 승계된다는 주장. 무효는 비승계의 예외가 아님(흡수 법리). 유지(기록)
- 2008두5773-1 `PriorCured w .rate`: 세율 누락의 치유. PriorCured .rate. "알 수 있었다"는 다른 사정과 법리의 한계(기간)는 규칙에 없음. 유지(기록, 약한 목표)
- 2010두12347-2 `Defective w`: 본세 기재로 알 수 있다는 원심·치유 여부. 보완 없음을 NotInPrior로 받음. 유지(표시)
- 2014두44434-2 `Defective w`: 불복 지장 없어 치유라는 원심. priorLacks가 답함. 유지
- 2017두51174-2 `PriorCured w .auditorNote`: 부기 누락 위법 주장. 세무조사결과통지 치유. 원고의 과세전적부심 주장은 별개 쟁점. 유지(약한 목표)
- 83누22-1 `OmissionNotVoid w .basis`: 당연무효 주장. 누락 사유만의 비무효(omission_voidable, 같은 판결 법리). 다른 무효 사유(작성일자 등)는 말하지 않음. 유지(표시)
- 83누55-1 `OmissionNotVoid w .basis`: 당연무효 주장. 같은 법리. 전심 주장은 별개. 유지
- 84누116-1 `Omitted w`: 원고가 산출근거를 알았다는 사정·뒤 보완통지 주장은 배척. Omitted(weak). 유지
- 85누56-1 `Omitted w`: 과세대상 불분명 주장, 판단유탈로도 파기. 치유 다툼 없음. Omitted(weak). 유지
- 86누673-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 87누545-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 87누545-2 `OmissionNotVoid w .perPerson`: 원심의 당연무효. 같은 판결 법리. 유지(표시)
- 88누7996-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 90누4198-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 92누13981-1 `PriorCured w .base ∧ PriorCured w .rate`: 고지서에 과세표준·세율 없어 위법 주장. 과세예고 치유. 유지(약한 목표)
- 93누3387-2 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 97누7233-2 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 98두10738-1 `Defective w`: 산출근거를 적었다는 원심. 계산명세서 누락을 판단 전제로. 유지(표시)
- 98두19650-1 `Omitted w`: 치유를 다툰 문장이 없음(치유 누락 아님). Omitted만 말함(weak_goals). 유지
- 98두892-2 `PerPersonSpecified w`: 고지서를 개인별 납부에 못 쓴다는 주장은 징수 편의 문제로 배척. PerPersonSpecified가 답함. 유지(약한 목표)
- 99두3089-1 `EffectiveToAll w ∧ OmissionNotVoid w .perPerson`: 당연무효·부존재 주장. EffectiveToAll ∧ OmissionNotVoid. 유지(약한 목표)

### pit94 (5건)

- 2005두5369-1 `RightItem w`: 철거 전 주거 사용이라 권리 양도 아니라는 주장. planApproved 요건의 RightItem이 답함. 유지(약한 목표)
- 2007두4490-1 `¬ Taxable w`: 신주인수권이 주식 등에 드는지. a1 ¬sameAsShare는 다툼이 된 판단이고 결론에 가까움. 유지(표시)
- 2011두23016-1 `LandItem w`: 구축물이 토지와 별개·감가상각자산이라는 주장. integratedWithLand가 답함. 사업소득은 다투지 않음. 유지(약한 목표)
- 2013두10519-1 `LandItem w`: 권리 양도라는 원심. a1 keptBuyerPosition이 다툼이 된 판단. 미등기 중과는 별개. 유지(표시)
- 98두20018-3 `AccessoriesTaxable w`: 부속설비·건설가계정이 과세 자산인지. AccessoriesTaxable이 답함. 사업소득은 다투지 않음. 유지

### acq7 (53건)

- 2000두499-1 `¬ Liable w`: 담보 가등기·본등기 위임·취득신고로 취득이라는 피고 주장. 청산·등기 요건이 답함. 합의해제 상고이유는 취득 전제라 판단 안 함. 유지
- 2002두1144-1 `¬ Liable w`: 지분 증가가 있다는 다툼. Increased 요건이 답함. 유지
- 2002두12762-1 `¬ Liable w`: 징수금 완납이 사실상 취득이라는 원심. 분양처분 고시 요건이 답함. 유지
- 2002두2079-1 `Acquired w ∧ ¬ NonTaxed w`: 공유물 분할 비과세 주장. ¬NonTaxed가 답함. 유지
- 2003두10343-2 `Acquired w`: 지분 범위·미사용 다툼 중 지분 범위는 Acquired가 답하지 않음(지분 개념 없음). 결론은 납세의무 자체. 유지(기록)
- 2003두7453-1 `Acquired w`: 취득 시기(사용 가능일 기산) 주장은 유예기간 쟁점. 취득 자체는 Acquired. 유지
- 2004두6136-1 `Acquired w`: 담보 목적 공동매수라는 주장 배척. 원인 sale·대금 완납. 유지(기록)
- 2004두6761-1 `Acquired w`: 조합원의 사실상 취득 시점 다툼. 유지
- 2005두13360-1 `Acquired w`: 명의신탁자라 취득 아니라는 다툼. 대금 완납 경로. 유지
- 2005두9491-1 `Acquired w`: 상속포기·한정승인. 1가구1주택·자경농지 비과세는 판결이 해당 없음을 말하나 규칙에 없고 다툼이 뚜렷하지 않음. 유지(기록, 공백)
- 2006두15929-1 `¬ Liable w`: 조합원분 외 부분의 신탁 비과세. memberShare·2009 요건이 답함. 유지
- 2006두9320-1 `¬ Liable w`: 같은 신탁 비과세. 유지
- 2007두10297-1 `¬ Liable w`: 부부간 주식 이전의 지분 불변. Increased가 답함. 유지
- 2009두20816-1 `¬ Liable w`: 기부채납 비과세 부동산의 간주취득. 같은 판결 법리(donation) 사용, 순환에 가까움(표시). 유지
- 2010두28151-1 `¬ Liable w`: 뒤 등기가 새 취득이라는 다툼. AlreadyAcquired. 유지
- 2011두28714-1 `¬ Liable w`: 신탁 부동산도 법인 보유라는 원심. 법리가 답함. 유지
- 2011두28714-2 `¬ Liable w`: 말소등기 없어 법인 소유라는 원심. corpPropertyRescinded(평가). 유지(표시)
- 2014두13706-1 `¬ Liable w`: 양도담보 반환의 과점주주 취득 여부. 지분 비율 요건. 유지
- 2014두36266-1 `¬ Liable w`: 신탁 부동산 간주취득. 법리. 유지
- 2014두43110-1 `¬ Liable w`: 명의신탁 3자간 뒤 등기. AlreadyAcquired(상고심 새 주장은 판단 대상 아님). 유지
- 2014두43554-1 `¬ Liable w`: 환급 때 재취득이라는 피고 주장. AlreadyAcquired. 유지
- 2015두39026-1 `Acquired w`: 명의수탁자라 취득 아니라는 주장. 계약·대금 완납. 유지
- 2015두44363-1 `¬ Liable w`: 환급 때 새 취득이라는 피고 주장. AlreadyAcquired. 유지
- 2015두49696-2 `¬ Liable w`: 신탁 무효 주장 배척은 별개 판시사항[1]로 대장 쟁점 아님. 재취득 여부만. 유지(기록)
- 2015두52296-1 `Acquired w`: 실질과세(사용·수익 못 함) 주장. 형식 취득 법리와 decedentOwned. 유지(표시)
- 2015두52296-3 `¬ Liable w`: 유치원 건물 명의신탁 무효. a1 ¬decedentOwned. 유지(순환 표시)
- 2015두60808-1 `¬ Liable w`: 환급 때 새 취득이라는 피고 주장. AlreadyAcquired. 유지
- 2017두67810-1 `¬ TrustorLiable w ∧ ¬ ByPayment w`: 원고의 사실상 취득(대금 거의 전부 지급)이 목표에 없었음. **고침**: ∧ ¬ByPayment
- 2018두38345-1 `Acquired w ∧ ¬ Undone w`: 해제 조정으로 경정청구 가능하다는 주장. 등기 후라 ¬Undone. 후발적 경정청구 사유는 절차 쟁점(규칙 밖). 유지(기록)
- 2020두49997-1 `(w.builder ∨ w.ownerAtUsable) ∧ w.usable`: 위탁자가 건축 납세의무자라는 원심. 사용승인 당시 소유자 요건. 유지(약한 목표)
- 2025두33790-1 `¬ Liable w`: 수익권 상속이 취득이라는 다툼. 금전청구권 법리. 유지
- 64누84-1 `¬ Liable w`: 원인무효 등기명의자. sellerNoTitle. 유지
- 79누305-1 `Acquired w`: 양도담보는 취득 아니라는 주장 배척. 형식 취득. 유지
- 84누52-1 `Acquired w ∧ ¬ NonTaxed w`: 실질과세·신탁 비과세 확대 주장. ¬NonTaxed. 유지
- 85누1008-1 `¬ Liable w`: 원상회복 등기가 새 취득이라는 다툼. rescissionRestore. 유지
- 87누22-1 `Acquired w ∧ ¬ NonTaxed w`: 신탁자가 취득자라는 원심. 수탁자 계약·대금. 유지
- 87누377-1 `Acquired w ∧ ¬ Undone w`: 합의해제하면 취득 아니라는 주장. ¬Undone. 감면 추징은 별개. 유지
- 87누581-1 `Acquired w ∧ ¬ NonTaxed w`: 양도담보 해제 환원은 비과세라는 주장. ¬NonTaxed. 유지
- 88누919-1 `Acquired w ∧ ¬ NonTaxed w`: 명의신탁은 신탁 비과세라는 주장. ¬NonTaxed. 유지
- 89누3489-1 `Acquired w ∧ ¬ NonTaxed w`: 신탁해지 환원 비과세 주장. ¬NonTaxed. 유지
- 90누5016-1 `Acquired w ∧ ¬ NonTaxed w`: 소유권 환원이라 취득 아니라는 주장. 형식 취득. 비과세 부정 포함. 유지
- 90누7906-1 `Acquired w ∧ ¬ Undone w`: 증여 합의해제. ¬Undone. 증여세 판례 원용은 배척. 유지
- 92누16843-1 `Acquired w`: 금융리스 이용자가 취득자라는 원심. 대금 지급 승계취득. 리스 편의명의 무효(leaseConvenienceName)의 뜻이 임대인에게도 걸리는 기존 공백 기록. 유지
- 94누10627-1 `Acquired w`: 실질 취득자가 계열회사라는 원심. 계약·잔금. 중과는 별개. 유지
- 94누12241-1 `¬ Liable w`: 이용자 명의 등기는 취득이라는 원심. leaseConvenienceName. 유지
- 94누4356-2 `ShareEvent w`: 과점주주 취득 해당. 과세표준 범위는 별개. 유지
- 94누910-2 `Acquired w ∧ ¬ Undone w ∧ ¬ w.contractVoid`: 해제·원인무효로 취득 없다는 주장 중 원인무효가 목표에 없었음. **고침**: ∧ ¬contractVoid (근거 구절이 약함, 표시)
- 95누12750-1 `Acquired w ∧ ¬ Undone w`: 등기 말소(합의해제). ¬Undone. 비업무용 중과는 별개. 유지
- 95누7970-1 `Acquired w ∧ ¬ Undone w`: 합의해제. ¬Undone. 유지
- 96누17486-1 `Acquired w ∧ ¬ w.stateAcquirer`: 국(철도청) 지위 승계 비과세 항변이 규칙에 없었음. **고침**: stateAcquirer. 비과세 관행·신의칙은 별개 판시사항[2]. 유지(표시)
- 98두14228-1 `Acquired w ∧ ¬ Undone w ∧ ¬ w.contractVoid`: 농지취득자격증명 없어 취득 없다는 다툼이 목표에 없었음(증여 갈래는 contractVoid를 안 봄). **고침**: ∧ ¬contractVoid (근거가 법률 판단 문장, 표시)
- 98두17067-1 `¬ Liable w`: 매매이므로 취득이라는 다툼·토지거래신고. 대물변제 등기 요건. 유지
- 99두5955-2 `¬ ByPayment w`: 취득신고 뒤 해제 주장은 신의칙 문제로 별개. a1 ¬almostAllPaid. 유지(표시)

## 4. 반대 결론 시험

명령: 영역 Rules를 `lake build`한 뒤 `lake env lean <파일>`. 반대 증명이 안 나왔다는 것은 규칙이 맞다는 증거가 아니다. 시도한 방법(simp)으로 안 나왔다는 뜻이다.

### ntc9 `NotDisputable` (쓰는 판결: 2002두9971뿐)

고치기 전 파일(`b40d4906`의 `Rules.lean` 뒤에 `import` 줄을 뺀 이 내용을 붙여 `NtcBeforeRun.lean`으로 실행했다):
```lean
import VerifiedJudgeKr.NTS.Notice.Rules
open VJK.NTS.Notice
-- A. 당초 처분의 당연무효 여부를 전혀 말하지 않고 NotDisputable
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : NotDisputable w :=
  ⟨_, _, _, f1, f2, f3, by decide, by decide⟩
-- B. 반대 결론(다툴 수 있다)
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : ¬ NotDisputable w := by
  simp [NotDisputable, f1, f2, f3]
-- C. 반대 결론(위법)
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : Defective w := by
  simp [Defective, NotInPrior, f1, f2, f3]
```
출력(A가 통과, B·C 실패):
```
NtcBeforeRun.lean:209:65: error: unsolved goals
w : World
f1 : w.originalDate = some 19970501
f2 : w.expiry = some 19970611
f3 : w.increaseDate = some 19981207
⊢ False
NtcBeforeRun.lean:213:59: error: unsolved goals
w : World
f1 : w.originalDate = some 19970501
f2 : w.expiry = some 19970611
f3 : w.increaseDate = some 19981207
⊢ ∃ i, Required w i ∧ i ∈ w.missing ∧ i ∈ w.priorLacks
exit 1
```

고친 뒤 파일:
```lean
import VerifiedJudgeKr.NTS.Notice.Rules
open VJK.NTS.Notice
-- A. 당연무효 여부를 말하지 않으면 NotDisputable 은 서지 않는다 (실패해야 정상)
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : NotDisputable w := by
  refine ⟨?_, _, _, _, f1, f2, f3, by decide, by decide⟩
-- B. 반대 결론(다툴 수 있다) (실패해야 정상)
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : ¬ NotDisputable w := by
  simp [NotDisputable, f1, f2, f3]
-- C. 반대 결론(위법) (실패해야 정상)
example (w : World) (f1 : w.originalDate = some 19970501) (f2 : w.expiry = some 19970611)
    (f3 : w.increaseDate = some 19981207) : Defective w := by
  simp [Defective, NotInPrior, f1, f2, f3]
-- D. 당초 처분이 당연무효이면 NotDisputable 이 아니다 (성공해야 정상)
example (w : World) (h : w.originalVoid) : ¬ NotDisputable w := fun n => n.1 h
```
출력(A·B·C 실패, D 통과):
```
ExNtcAfter.lean:5:63: error: unsolved goals
w : World
f1 : w.originalDate = some 19970501
f2 : w.expiry = some 19970611
f3 : w.increaseDate = some 19981207
⊢ ¬w.originalVoid
ExNtcAfter.lean:9:65: error: unsolved goals
w : World
f1 : w.originalDate = some 19970501
f2 : w.expiry = some 19970611
f3 : w.increaseDate = some 19981207
⊢ w.originalVoid
ExNtcAfter.lean:13:59: error: unsolved goals
w : World
f1 : w.originalDate = some 19970501
f2 : w.expiry = some 19970611
f3 : w.increaseDate = some 19981207
⊢ ∃ i, Required w i ∧ i ∈ w.missing ∧ i ∈ w.priorLacks
exit 1
```

### acq7 `PropertyLiable`

`Liable`을 거쳐 이 규칙을 쓸 수 있는 acq7의 모든 쟁점(증명·미증명) 가운데 법원 결론 방향이 있는 111건에 대해, 대장의 findings·assessments만으로 반대 결론을 시도했다. "전"은 `b40d4906`의 규칙과 대장, "후"는 고친 규칙과 대장이다. 방향이 `undetermined`인 6건은 반대 결론이 없어 뺐다. `-- 사건 목표` 아래 theorem에 오류가 없으면 반대가 증명된 것이다.

생성 코드(`opp2.py`):
```python
# 사용법: python3 -B opp2.py <전|후> <출력 lean>   (레포 루트에서)
# acq7 의 모든 쟁점에 대해 대장의 findings·assessments 만으로 법원의 반대 결론을 simp 로 시도한다. 오류가 없는 theorem = 반대가 증명됨.
import json,glob,subprocess,sys,re
BASE='b40d4906'
S='Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed'
def show(p): return subprocess.run(['git','show',f'{BASE}:{p}'],capture_output=True,text=True,check=True).stdout
before=sys.argv[1]=='전'
if before:  # 고치기 전: b40d4906 의 Rules.lean 뒤에 붙여 그 파일 하나로 컴파일한다
    o=[show('VerifiedJudgeKr/LocalTax/Acquisition/Rules.lean'),'open VJK.LocalTax.Acquisition','']
    files=subprocess.run(['git','-c','core.quotepath=false','ls-tree','--name-only',BASE,'docs/acq7/ledger/'],capture_output=True,text=True,check=True).stdout.split('\n')
    files=sorted(f for f in files if f.endswith('.json'))
else:
    o=['import VerifiedJudgeKr.LocalTax.Acquisition.Rules','open VJK.LocalTax.Acquisition','']
    files=sorted(glob.glob('docs/acq7/ledger/*.json'))
skipped=[]
for f in files:
    for i in json.loads(show(f) if before else open(f).read())['issues']:
        c=i.get('court_conclusion')
        if c not in ('liable','notLiable'): skipped.append((i['id'],c)); continue
        goal='¬ Liable w' if c=='liable' else 'Liable w'
        prem=i.get('findings',[])+i.get('assessments',[])
        h=' '.join(f"({p['name']} : {p['prop']})" for p in prem)
        names=''.join(', '+p['name'] for p in prem)
        o.append(f"-- {i['id']} {goal}\nexample (w : World) {h} : {goal} := by\n  simp [{S}{names}]\n")
open(sys.argv[2],'w').write('\n'.join(o))
print('결론 방향이 없어 뺀 쟁점:',skipped)
```

집계 코드(`count.py`):
```python
# 사용법: python3 -B count.py <lean> <lake env lean 의 출력>
import re,sys
L=open(sys.argv[1]).read().split('\n'); out=open(sys.argv[2]).read()
starts=[(n+1,l[3:]) for n,l in enumerate(L) if re.match(r'-- \S+-\d+ ',l)]
err={int(m) for m in re.findall(r':(\d+):\d+: error',out)}
assert not [x for x in err if x<starts[0][0]], 'Rules 부분의 오류'
ok=[i for k,(n,i) in enumerate(starts) if not any(n<=x<(starts[k+1][0] if k+1<len(starts) else len(L)+1) for x in err)]
kinds=sorted({m for m in re.findall(r'error: (.*)',out)})
print('시험',len(starts),'/ liable 방향',sum('¬' in i for _,i in starts),'/ notLiable 방향',sum('¬' not in i for _,i in starts))
print('반대 결론이 증명된 것:',ok); print('오류 종류:',kinds)
```

실행:
```sh
python3 -B opp2.py 전 Opp_before.lean; lake env lean Opp_before.lean > opp_before.raw 2>&1; python3 -B count.py Opp_before.lean opp_before.raw
python3 -B opp2.py 후 Opp_after.lean;  lake env lean Opp_after.lean  > opp_after.raw  2>&1; python3 -B count.py Opp_after.lean opp_after.raw
```
출력(전):
```
결론 방향이 없어 뺀 쟁점: [('2000두2204-1', 'undetermined'), ('2020두49324-2', 'undetermined'), ('2025두35008-1', 'undetermined'), ('2025두35070-1', 'undetermined'), ('2025두35801-1', 'undetermined'), ('78누288-1', 'undetermined')]
lake env lean Opp_before.lean → exit 1
시험 111 / liable 방향 62 / notLiable 방향 49
반대 결론이 증명된 것: []
오류 종류: ['unsolved goals']
```
출력(후):
```
결론 방향이 없어 뺀 쟁점: [('2000두2204-1', 'undetermined'), ('2020두49324-2', 'undetermined'), ('2025두35008-1', 'undetermined'), ('2025두35070-1', 'undetermined'), ('2025두35801-1', 'undetermined'), ('78누288-1', 'undetermined')]
lake env lean Opp_after.lean → exit 1
시험 111 / liable 방향 62 / notLiable 방향 49
반대 결론이 증명된 것: []
오류 종류: ['unsolved goals']
```

예외 사정(국의 취득)이 있는 세계. 고치기 전 파일(`b40d4906`의 `Rules.lean` 뒤에 `import` 줄을 뺀 이 내용을 붙여 실행. 출력 없음, exit 0: 국의 취득을 적을 자리가 없어 `Liable`이 선다):
```lean
import VerifiedJudgeKr.LocalTax.Acquisition.Rules
open VJK.LocalTax.Acquisition
-- 96누17486 형 사실(매매·대금 완납). 국(國)의 취득이라는 사정을 적을 자리가 없어 Liable 이 선다.
example : Liable { World.base with subject := .property, cause := .sale, buyerParty := True, paidInFull := True } := by
  simp [Liable, PropertyLiable, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, World.base]
```
고친 뒤 파일(출력 없음, exit 0):
```lean
import VerifiedJudgeKr.LocalTax.Acquisition.Rules
open VJK.LocalTax.Acquisition
-- 국(國)의 취득이면 같은 매매·완납 사실에도 납세의무가 없다
example : ¬ Liable { World.base with subject := .property, cause := .sale, buyerParty := True, paidInFull := True, stateAcquirer := True } := by
  simp [Liable, PropertyLiable, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, World.base]
-- 국의 취득이 아니면 그대로 선다
example : Liable { World.base with subject := .property, cause := .sale, buyerParty := True, paidInFull := True } := by
  simp [Liable, PropertyLiable, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, World.base]
```

vat6의 두 건과 acq7의 나머지 세 건은 목표만 바꿨고 규칙은 그대로다.
