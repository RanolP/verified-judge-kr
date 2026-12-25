# 반대 결론 시험: 22개 영역 (main 잔여분)

기준 커밋 f0cf5618, 2026-12-25. 규칙·대장·증명은 고치지 않았다.

## 요약

법원과 반대되는 결론이 대장 전제에서 증명된 쟁점: **13건** (nts55 6, gift45 3, lease3 2, pit98 1, pit96 1). 이 밖에 (라) 5건(gift44 2, gift45 3), (마) 1건(pit_onehouse), 사건 없이 world로만 보인 갈래 충돌 3건(acq10 2, tort766 1).
처음 확인한 것은 nts55(6건)다. 나머지 7건은 대장·노트에 이미 적힌 공백이나 충돌의 재현이다: pit98 1, gift45 `rule_gap` 2, lease3 `rule_gap` 2, pit96·gift45 `rule_conflict` 각 1. (다) 대장 전제가 틀린 것으로 판정한 건은 없다(대장 전제의 정확성은 따로 검토하지 않았다).

| 영역 | 갈래 | 시험한 갈래 | 시험한 쟁점 | 시도 목표 | 걸린 목표 | 대조군 | 반대 증명 |
|---|---:|---:|---:|---:|---:|---:|---|
| pit104 | 27 | 23 | 23 | 33 | 0 | 8/10 | 0 |
| nts26 | 33 | 24 | 72 | 144 | 0 | 4/24 | 0 |
| nts45 | 24 | 23 | 51 | 334 | 7 | 19/22 | 0 |
| nts55 | 57 | 37 | 45 | 175 | 8 | 14/22 | 6 (나) |
| pit98 | 55 | 32 | 48 | 992 | 10 | 20/27 | 1 (가) |
| dui44 | 32 | 30 | 79 | 638 | 76 | 24/48 | 0 |
| tort766 | 17 | 13 | 200 | 736 | 2 | 47/104 | 0 (+월드 증인 1) |
| wage36 | 18 | 18 | 71 | 420 | 19 | 34/36 | 0 |
| lease3 | 24 | 23 | 142 | 831 | 84 | 28/51 | 2 (나) |
| traffic3 | 26 | 23 | 61 | 298 | 0 | 25/38 | 0 |
| metro13 | 38 | 37 | 106 | 395 | 8 | 21/40 | 0 |
| lux13 | 77 | 60 | 39 | 154 | 0 | 10/18 | 0 |
| farm69 | 28 | 28 | 32 | 95 | 0 | 4/19 | 0 |
| pit_onehouse | 43 | 42 | 110 | 872 | 10 | 20/68 | 0 (+마 1) |
| nts39 | 43 | 41 | 113 | 307 | 0 | 23/79 | 0 |
| gift45 | 18 | 18 | 120 | 638 | 79 | 49/64 | 3 (나 2, 판례 충돌 1; +라 3) |
| acq10 | 43 | 29 | 55 | 1035 | 4 | 21/22 | 0 (+월드 증인 2) |
| pit96 | 58 | 57 | 132 | 516 | 6 | 18/41 | 1 (가) |
| inh60 | 21 | 18 | 152 | 354 | 4 | 8/41 | 0 |
| inh13 | 31 | 21 | 43 | 246 | 2 | 21/24 | 0 |
| gift35 | 34 | 26 | 23 | 98 | 0 | 10/18 | 0 |
| gift44 | 27 | 13 | 12 | 29 | 2 | 11/11 | 0 (+라 2) |
| 합계 | 774 | 636 | 1729 | 9340 | 321 | 439/827 | 13 |

### 사람이 정할 것

1. nts55: 부정 결론이 예외를 빼지 않는 설계(`Rules.lean` 주석)를 유지할지. `Unlawful`은 결론 술어라 법원과 반대 결론이 증명된다.
2. 본문 요건만 결론 목표로 두는 설계(gift44 `Presumed44`, tort766 `Lapsed`, gift45 `Deemed`(2011두181, 89누7443, 90누1441), 그 밖에 "읽기만"으로 적은 것들)를 결론으로 셀지.
3. gift45 86누486: 그 판결과 뒤의 판례 가운데 어느 쪽을 따를지. 근거: 86누486은 회원명부 등재에 적용했고, 규칙은 86누341·88누2755(등기등을 요하는 재산에 계약상 장부 채권 불포함)를 따른다.

## 방법

1. **자동 탐색**: 대장 쟁점마다 그 사건의 `Findings`·`Assessments`를 전제로, `rules.json`의 **다른 결론 목표 전부**를 아래 전술 `opp`(백트래킹 증명 탐색)로 시도했다. 법원 결론이 없는 쟁점은 뺐다. 판례 모듈만 `lake build`하고 시험 파일은 `lake env lean`으로 돌렸다.
2. **대조군**: 같은 전술로 이미 증명된 목표를 다시 찾게 했다. **827건 중 439건(53%)** 만 찾았다. "안 걸림"은 규칙이 맞다는 증거가 아니다. "시도한 방법으로는 안 나왔다"는 뜻이다.
3. **부분 증명 재탐색**: 미증명 쟁점 중 `partial_holding`이 있는 것은 그것을 전제에 더해 같은 전술을 다시 돌렸다. lease3 2016다248431의 `Opposable`처럼 1번에서 안 나온 것이 나왔다. 표의 "시도 목표"·"걸린 목표"는 1번만 센 값이다.
4. **손 시험**: 걸린 것과 규칙 정의를 읽고 후보를 손으로 증명했다.
5. **갈래**: 결론 술어에서 닿는 `Rules.lean`의 Prop 정의·생성자를 하나씩 셌다. "시험한" 갈래는 대장의 `holding`/`partial_holding` 증명항이나 타입이 직접 쓰는 것이다. 정의 안의 `∨`·`match` 갈래는 따로 세지 않았고, `simp`로 펼쳐 쓴 정의는 못 한 쪽으로 잡혔을 수 있다.

기존의 반대 결론 시험 기록: `rules_notes.md`·`ledger_gaps.txt`·`review_notes.md`를 키워드로 검색했고, 영역 전체를 반대 방향으로 시험한 기록은 찾지 못했다. 대장의 `rule_conflict`(22개 영역에 6쟁점)는 "이미 알려짐"으로 표시했다.

원인 갈래: (가) 규칙이 조문보다 넓다 (나) 예외가 규칙에 없다 (다) 대장 전제가 틀렸다 (라) 목표가 약해 양쪽 성립 (마) 실제로는 반대가 아니다.

재현 파일은 저장해서 저장소 루트에서 판례 모듈을 만든 뒤(`lake build VerifiedJudgeKr.<영역>.Cases`) `lake env lean <파일>`로 돌린다.

## 영역별 결과

### pit104

규칙 정의·생성자 27개 중 증명에 쓰여 시험 대상이 된 것 23개, 못 한 것 4개. 쟁점 33개(법원 결론 없음 5) 중 반대 목표를 시도한 쟁점 23개, 시도한 목표 33개, 걸린 목표 0개, 대조군 8/10.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `ExclusionInForce`, `HeldAtLeast`, `HeldUnder`, `Until`

걸린 목표 없음. `Applies`/`Excepted`는 적용 요건과 예외를 따로 둔 구조다(읽기만, 함께 성립하는 world는 시험하지 않음).

### nts26

규칙 정의·생성자 33개 중 증명에 쓰여 시험 대상이 된 것 24개, 못 한 것 9개. 쟁점 84개(법원 결론 없음 12) 중 반대 목표를 시도한 쟁점 72개, 시도한 목표 144개, 걸린 목표 0개, 대조군 4/24, 시간 초과 13.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Enumerated`, `Period.ig1985`, `Period.ig1991base`, `Period.ig1993`, `Period.ig1995base`, `Period.ig1995long`, `Separate`, `StartsOn.shifted`, `StartsOn.withholding`

걸린 목표 없음. 그러나 대조군이 4/24라서 이 영역의 자동 탐색은 사실상 근거가 되지 않는다(`nextDay` 날짜 계산에서 시간 초과. 전술을 두 번 고쳤으나 그대로였다).
손으로 읽은 것: `Expired`와 `Within`은 `StartsOn`·`Period`의 값이 하나면 함께 성립하지 않는다. `Period`의 생성자는 `levy`·`liable`·날짜·요건으로 갈린다(`Main`은 `listed`를 포함하지 않는다). `StartsOn.secondary`와 `StartsOn.shifted`는 `shifted`에 `liable` 조건이 없어 겹칠 수 있다(읽기만, 증명 안 함, 그런 사건 사실 조합은 찾지 않음).

### nts45

규칙 정의·생성자 24개 중 증명에 쓰여 시험 대상이 된 것 23개, 못 한 것 1개. 쟁점 54개(법원 결론 없음 3) 중 반대 목표를 시도한 쟁점 51개, 시도한 목표 334개, 걸린 목표 7개, 대조군 19/22.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Lawful`

걸림 7건은 모두 (마).
- `¬ OriginalOpen w` (2009두20274, 2009두23587, 2015두36003): `OriginalOpen`은 증액경정이 있을 때만 성립하는 요건이라, 증액경정이 없으면 그 부정이 참이다.
- `Ground w`(2017두38812 두 쟁점), `SubjectCovered w`(2025두34152), `SubsequentTimely w`(2009두22379): 요건 하나이고 법원의 불허 이유와 다른 요건이다.

### nts55

규칙 정의·생성자 57개 중 증명에 쓰여 시험 대상이 된 것 37개, 못 한 것 20개. 쟁점 50개(법원 결론 없음 5) 중 반대 목표를 시도한 쟁점 45개, 시도한 목표 175개, 걸린 목표 8개, 대조군 14/22, 시간 초과 1, 재귀 한도 4.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Before`, `ClaimStartL.decision`, `ClaimStartL.deemed`, `ClaimStartL.disp`, `ClaimStartU.followup`, `ClaimTimely.extended`, `Decided`, `DeemedOff`, `ExtWithin`, `HsaLate.objection`, `HsaLate.year`, `HsaTimely.known`, `Noticed`, `OneTier`, `Proper`, `SuitDateL.amended`, `SuitStartL.deemed`, `SuitStartL.followup`, `SuitStartL.reclaim`, `SuitStartU.reclaim`

**반대 증명 6쟁점, 원인 (나).** 규칙 `NotExhausted`(`VerifiedJudgeKr/NTS/Appeal/Rules.lean` 405행)와 `Unlawful`(517행).
`ExhaustOk`는 정당한 사유 `Excused`(391행)를 받아들이지만 `NotExhausted`는 그것을 빼지 않는다. 그래서 법원이 전심절차 없이도 적법하다고 한 사실에서 결론 술어 `Unlawful w`(부적법)가 나온다. 2005두10170(2쟁점)·2009두13436은 `ExhaustOk w`와 `Unlawful w`가 같은 전제에서 함께 증명된다. 85누147·89누923·99두1557-3은 미증명 쟁점이며 전제만으로 `Unlawful w`가 나온다.
- 판결 원문(2005두10170, 2009두13436): 전심절차를 다시 거치게 하는 것이 가혹하다고 보이는 등 정당한 사유가 있으면 전심절차 없이 제소할 수 있다고 설시한다. 85누147·89누923·99두1557은 원문을 다시 읽지 않고 대장의 기록을 따랐다.
- 조문: 국세기본법 제56조(2003. 12. 30. 판, legalize-kr `82d7829d996`)는 필요적 전치를 정하고 이 예외는 적지 않는다. 예외는 판례 법리이며 규칙의 `ExhaustOk`에는 있다. 1980년대 사건 당시 조문은 확인 못 함.
- 알려짐 여부: `rules_notes.md`·`ledger_gaps.txt`에는 없다. 다만 `Rules.lean` 주석은 "예외는 여기서 부정하지 않는다"고 설계로 적어 두었다.
- 고칠 방향: `NotExhausted`(또는 `Unlawful`)에 `¬ Excused w`를 요구한다.
- 기댄 증명: `unlawful_of_notExhausted`를 쓰는 증명 10건 + 부분 증명 1건(이 영역에서 `Unlawful`을 말하는 증명 15 + 부분 3).

`ClaimLate`(`extended`를 빼지 않음), `SuitLate`(`corrected`를 빼지 않음)도 같은 꼴로 보인다. 읽기만 한 것이고 Lean으로 재현을 시도하지 않았다.
그 밖의 걸림 `ExhaustOk w`(2001두3525, 2023두39939)는 (마): 지방세 임의전치이고 법원의 각하 사유는 전심이 아니다.

#### 재현: nts55 (6쟁점)

`nts55.lean`:

```lean
import VerifiedJudgeKr.NTS.Appeal.Cases.C2005Du10170
import VerifiedJudgeKr.NTS.Appeal.Cases.C2009Du13436
import VerifiedJudgeKr.NTS.Appeal.Cases.C85Nu147
import VerifiedJudgeKr.NTS.Appeal.Cases.C89Nu923
import VerifiedJudgeKr.NTS.Appeal.Cases.C99Du1557
open VJK.NTS.Appeal

/- 법원: 적법(lawful). 대장은 ExhaustOk w 를 증명했다. 같은 전제에서 Unlawful w 도 나온다. -/
theorem opp_2005Du10170_1 (w : World) (hf : Cases.C2005Du10170.I1.Findings w)
    (ha : Cases.C2005Du10170.I1.Assessments w) : ExhaustOk w ∧ Unlawful w :=
  ⟨Cases.C2005Du10170.I1.holding w hf ha,
   unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f4 hf.f5)⟩

theorem opp_2005Du10170_2 (w : World) (hf : Cases.C2005Du10170.I2.Findings w)
    (ha : Cases.C2005Du10170.I2.Assessments w) : ExhaustOk w ∧ Unlawful w :=
  ⟨Cases.C2005Du10170.I2.holding w hf ha,
   unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f3 hf.f4)⟩

theorem opp_2009Du13436_1 (w : World) (hf : Cases.C2009Du13436.I1.Findings w)
    (ha : Cases.C2009Du13436.I1.Assessments w) : ExhaustOk w ∧ Unlawful w :=
  ⟨Cases.C2009Du13436.I1.holding w hf ha,
   unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f3 hf.f4)⟩

/- 미증명 쟁점 3건. 법원: 적법(lawful). -/
theorem opp_85Nu147 (w : World) (hf : Cases.C85Nu147.I1.Findings w) : Unlawful w :=
  unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f2 hf.f3)

theorem opp_89Nu923 (w : World) (hf : Cases.C89Nu923.I1.Findings w) : Unlawful w :=
  unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f2 hf.f3)

theorem opp_99Du1557_3 (w : World) (hf : Cases.C99Du1557.I3.Findings w) : Unlawful w :=
  unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f5 hf.f6)

#print axioms opp_85Nu147
#print axioms opp_89Nu923
#print axioms opp_99Du1557_3
#print axioms opp_2005Du10170_1
#print axioms opp_2005Du10170_2
#print axioms opp_2009Du13436_1
```

명령 `lake env lean nts55.lean` 의 출력 원문:

```
'opp_85Nu147' does not depend on any axioms
'opp_89Nu923' does not depend on any axioms
'opp_99Du1557_3' does not depend on any axioms
'opp_2005Du10170_1' does not depend on any axioms
'opp_2005Du10170_2' does not depend on any axioms
'opp_2009Du13436_1' does not depend on any axioms
```


### pit98

규칙 정의·생성자 55개 중 증명에 쓰여 시험 대상이 된 것 32개, 못 한 것 23개. 쟁점 51개(법원 결론 없음 3) 중 반대 목표를 시도한 쟁점 48개, 시도한 목표 992개, 걸린 목표 10개, 대조군 20/27, 시간 초과 2.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Has1989`, `Has2000`, `Has2002`, `Lacks2000`, `Lacks2002`, `Timing.balanceDue`, `Timing.balanceDueLate`, `Timing.built`, `Timing.builtEarlyUse`, `Timing.builtNoPermit`, `Timing.completion`, `Timing.division`, `Timing.expropriation`, `Timing.expropriationSuit`, `Timing.instHandover`, `Timing.instRegFirst`, `Timing.nearlyPaid`, `Timing.oldCorpContribution`, `Timing.possession`, `Timing.regBeforePay`, `Timing.replotting`, `Timing.succession`, `Timing.unclearReg`

**반대 증명 1건(2007두14107), 원인 (가). 이미 알려진 공백의 새 재현.** 규칙 `Timing.payment`(`VerifiedJudgeKr/PIT/TransferDate/Rules.lean` 398행 이하), 결론 `Unlawful`(507행).
법원은 장기할부조건이므로 첫회 부불금 지급일(1994. 10. 25.)이 양도시기라 했다. 본문 생성자 `payment`에 "각 호에 해당하지 않을 것"이 없어 대금청산일(1996. 9. 5.)도 `Timing`이 되고, `Lawful w`와 `Unlawful w`가 함께 나온다.
- 판결 원문: 구 소득세법 시행령 제53조 제1항 제3호 본문(장기할부조건)에 따라 처분이 적법하다고 했다.
- 조문(1993. 12. 31. 판, legalize-kr `fcedac60a58`): 제53조 제1항 본문은 각 호에 해당하는 경우를 대금청산일 원칙에서 명시적으로 뺀다. 규칙이 조문보다 넓다.
- 알려짐: `docs/pit98/rules_notes.md`가 "`Timing`은 함수가 아니다. … 검토자가 걸러야 한다"고 적었다.
- 고칠 방향: `payment` 생성자에 각 호(분명하지 않음, 청산 전 등기, 장기할부, 자기건설, 상속·증여 등)의 부정을 요구한다.
- 기댄 증명: `Timing.payment`를 쓰는 증명 13건 + 부분 1건.

시도했으나 안 나옴: 89누4130(`regCause`로 `Unlawful`), 94누14827(`regCause`로 `Lawful`). `regCause`의 `NewAct w c`가 후보일 `c`(1973, 1980년)를 1983년 이후로 요구해 그 방법으로는 막혔다.
그 밖의 걸림 9건은 (마): `At w .b`는 "사건 `b`로 시기가 정해진다"는 약한 목표이고, 법원이 스스로 쓴 기준(2013두2037, 95누7475 등)도 걸린다. 2007두14107의 `At w .payment`는 위 반대 증명과 같은 원인이다.

#### 재현: pit98 (2007두14107)

`pit98.lean`:

```lean
import VerifiedJudgeKr.PIT.TransferDate.Cases.C2007Du14107
open VJK.PIT.TransferDate

/- 2007두14107. 법원: 처분(첫회 부불금일 1994.10.25.)이 맞다. 대장은 Lawful w 를 증명했다.
   같은 전제에서 본문(대금청산일 1996.9.5.) 생성자로 Unlawful w 도 나온다. -/
theorem opp_2007Du14107 (w : World) (hf : Cases.C2007Du14107.I1.Findings w) :
    Lawful w ∧ Unlawful w := by
  refine ⟨Cases.C2007Du14107.I1.holding w hf, ?_⟩
  have hn : NewAct w 19960905 :=
    newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)
  exact (Timing.payment 19960905 hn hf.f11).unlawful hf.f12 (by simp [Premise.Fits])

#print axioms opp_2007Du14107
```

명령 `lake env lean pit98.lean` 의 출력 원문:

```
'opp_2007Du14107' depends on axioms: [propext]
```


### dui44

규칙 정의·생성자 32개 중 증명에 쓰여 시험 대상이 된 것 30개, 못 한 것 2개. 쟁점 84개(법원 결론 없음 5) 중 반대 목표를 시도한 쟁점 79개, 시도한 목표 638개, 걸린 목표 76개, 대조군 24/48.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Repeat`, `byVersion`

걸림 76건은 모두 (마)로 읽었다(목표의 뜻으로 가름. 사건마다 원문을 읽지는 않음).
- `¬ Tier w k`, `¬ Repeat w`: 유죄 사건이라도 측정거부 사건처럼 농도가 없거나, 농도가 k 미만이거나, 그 단계·가중 조항이 시행 전이면 참이다.
- `NotComplied w`(2001도5987, 2002도6632, 2012도11162): 무죄 사건이지만 불응 외의 요건 때문이다.
`Refusal`/`RefusalExcepted`, `Repeat`/`RepeatVoid`는 본문과 예외가 분리돼 있다(읽기만).

### tort766

규칙 정의·생성자 17개 중 증명에 쓰여 시험 대상이 된 것 13개, 못 한 것 4개. 쟁점 237개(법원 결론 없음 37) 중 반대 목표를 시도한 쟁점 200개, 시도한 목표 736개, 걸린 목표 2개, 대조군 47/104.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Alive.afterAck`, `Alive.running`, `Interrupted`, `MinorTolled`

걸림 2건(2018다239455, 2018다286925의 `LateAfterRelief w`)은 (마): 이 술어만으로 시효 완성이 아니다.
갈래 충돌(월드 증인): `LongLapsed`는 `LongExcluded`를 빼지 않아 한 world에서 `LongExcluded w`와 `Lapsed w`(시효 항변의 본문 요건)가 함께 성립한다. 대장 사건의 전제에는 `tortOn`이 함께 있는 `LongExcluded` 사건이 없어 **사건 재현은 없다**. `Lapsed`는 주석상 "본문 요건"이므로 (라) 또는 (나)는 사람이 정할 일이다. `Lapsed`를 쓰는 증명 24건(`LongLapsed` 6 + 부분 1).

#### 재현: tort766 (갈래 충돌, 사건 아님)

`tort766.lean`:

```lean
import VerifiedJudgeKr.Civil.TortLimitation.Rules
open VJK.Civil.TortLimitation

/- 1950년 불법행위, 2016년 제소, 과거사 제3·4호 사건에 위헌결정 적용. -/
def wp : World :=
  { World.base with
    basis := .tort, tortOn := fun t => t = 19501018, claimDate := some 20161115
    pastHistory34 := True, unconstApplies := True }

theorem longClash : LongExcluded wp ∧ Lapsed wp := by
  refine ⟨⟨trivial, Or.inr trivial⟩, Or.inr ⟨20161115, rfl, rfl, 19501018, rfl, ?_⟩⟩
  simp [addYears, longYears, PublicMoney, wp, World.base]

#print axioms longClash
```

명령 `lake env lean tort766.lean` 의 출력 원문:

```
'longClash' depends on axioms: [propext]
```


### wage36

규칙 정의·생성자 18개 중 증명에 쓰여 시험 대상이 된 것 18개, 못 한 것 0개. 쟁점 81개(법원 결론 없음 10) 중 반대 목표를 시도한 쟁점 71개, 시도한 목표 420개, 걸린 목표 19개, 대조군 34/36.

못 한 갈래(없음): —

걸림 19건은 (마): `Employer w`, `Terminated w`는 구성요건 하나라서 무죄 사건에서도 참일 수 있다. `Offense`는 `Exempt`를 빼지 않는 구조다(읽기만).

### lease3

규칙 정의·생성자 24개 중 증명에 쓰여 시험 대상이 된 것 23개, 못 한 것 1개. 쟁점 156개(법원 결론 없음 14) 중 반대 목표를 시도한 쟁점 142개, 시도한 목표 831개, 걸린 목표 84개, 대조군 28/51, 시간 초과 1.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `ProvisoOn`

**반대 증명 2건, 원인 (나). 이미 알려진 공백의 새 재현.** 규칙 `Opposable`·`OppDefeated`(`VerifiedJudgeKr/Civil/Lease/Rules.lean`).
법원은 낙찰자에게 대항력을 주장하는 것이 신의칙(2000다24078-2는 금반언 포함)에 어긋난다고 했으나, `OppDefeated`(`Sham`·`NoTitle`·`NoNoticeBefore`·`OppLost`)에 이 사유가 없고 `Opposable`은 `OppDefeated`를 빼지 않아 `Opposable w`가 나온다.
- 판결: 2000다24078은 원문을 확인했다(배당요구 뒤 임대차 존속을 주장하는 것은 허용되지 않는다). 2016다248431은 대장의 인용(s26)과 `unproved_reason`을 따랐고 원문을 다시 읽지 않았다.
- 조문: 신의칙은 민법의 일반 원칙에서 온 법리다. 당시 주택임대차보호법·민법 조문은 확인하지 않았다.
- 알려짐: `ledger_gaps.txt`와 대장 `rule_gap`. `ledger_gaps.txt`는 2000다24078-2 항목에서 `rules_notes.md`에 이미 적힌 공백이라고 한다.
- 고칠 방향: `OppDefeated`에 신의칙 판단 항목을 더하고, 결론에 쓰는 `Opposable`은 그 부정을 요구한다. `Opposable`을 말하는 증명 9건.

그 밖의 걸림은 (마)로 읽었다.
- 적법 사건의 `¬ Priority w`: 상대방이 양수인이면 `Priority`의 상대방 유형이 아니라 참이 된다(2021다251929에서 확인. 다른 사건은 개별 확인 안 함).
- 위법 사건의 `LeaseCovered`/`Perfected`/`SmallTenant`: 요건 하나다.
`Priority`·`SmallPriority`도 `*Defeated`를 빼지 않는다(읽기만). 법인 임차인 사건(2003다2918, 2023다226866, 2024다215542)은 `LeaseCovered`까지만 걸렸고 `Opposable`은 나오지 않았다.

#### 재현: lease3 2000다24078-2, 2016다248431

> **표시:** 아래 반대 증명은 fa30bef1 기준이며 그 뒤 규칙 고침으로 지금 Rules에서는 컴파일되지 않는다.

`lease3.lean`:

```lean
import VerifiedJudgeKr.Civil.Lease.Cases.C2000Da24078
import VerifiedJudgeKr.Civil.Lease.Cases.C2016Da248431
open VJK.Civil.Lease

/- 2000다24078 쟁점 2. 법원: 낙찰자에게 대항력을 행사할 수 없다(신의칙·금반언). 대장 전제에서 Opposable w 가 나온다. -/
theorem opp_2000Da24078_2 (w : World) (hf : Cases.C2000Da24078.I2.Findings w) : Opposable w := by
  obtain ⟨x, y, hx, hy, hxd, hyd⟩ := hf.f3
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, 19950817, by simp [refDate, hf.f7, hf.f8],
    19950803, by decide, x, y, hx, hy, hxd, hyd⟩

/- 2016다248431. 법원: 대항력 주장은 신의칙에 반한다. 대장 전제에서 Opposable w 가 나온다. -/
theorem opp_2016Da248431 (w : World) (hf : Cases.C2016Da248431.I1.Findings w) : Opposable w := by
  have h := Cases.C2016Da248431.I1.partial_holding w hf
  exact ⟨h.1, 20120601, by simp [refDate, hf.f7, hf.f9], h.2⟩

#print axioms opp_2000Da24078_2
#print axioms opp_2016Da248431
```

명령 `lake env lean lease3.lean` 의 출력 원문:

```
'opp_2000Da24078_2' depends on axioms: [propext]
'opp_2016Da248431' depends on axioms: [propext, Quot.sound]
```

### traffic3

규칙 정의·생성자 26개 중 증명에 쓰여 시험 대상이 된 것 23개, 못 한 것 3개. 쟁점 65개(법원 결론 없음 4) 중 반대 목표를 시도한 쟁점 61개, 시도한 목표 298개, 걸린 목표 0개, 대조군 25/38.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `AccidentOnOrAfter`, `BarredStrict`, `OverLimit`

걸린 목표 없음. `Barred`는 "주장된 사유가 모두 불성립"이라는 약한 결론이라 `Prosecutable`과 함께 성립할 수 있다(읽기만).

### metro13

규칙 정의·생성자 38개 중 증명에 쓰여 시험 대상이 된 것 37개, 못 한 것 1개. 쟁점 110개(법원 결론 없음 4) 중 반대 목표를 시도한 쟁점 106개, 시도한 목표 395개, 걸린 목표 8개, 대조군 21/40.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `NotUsedInTime`

걸림 8건은 (마): 중과 아님 사건(2019두39918, 2003두7293, 79누73)의 `TriggerMet`/`Scope`는 요건 하나다. `Heavy` 자체는 안 나왔다.

### lux13

규칙 정의·생성자 77개 중 증명에 쓰여 시험 대상이 된 것 60개, 못 한 것 17개. 쟁점 43개(법원 결론 없음 4) 중 반대 목표를 시도한 쟁점 39개, 시도한 목표 154개, 걸린 목표 0개, 대조군 10/18.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `HouseVer.v00`, `HouseVer.v04`, `HouseVer.v05`, `HouseVer.v08`, `HouseVer.v12`, `HouseVer.v21`, `HouseVer.v75`, `HouseVer.v77`, `HouseVer.v95`, `OtherVenue.bath`, `OtherVenue.gamblingOld`, `OtherVenue.listed99`, `OtherVenue.ruleOther`, `OtherVenue.steam99`, `Over`, `ShipThreshold`, `inForce`

걸린 목표 없음. `Heavy`는 `Excepted`를 빼지 않는다(읽기만).

### farm69

규칙 정의·생성자 28개 중 증명에 쓰여 시험 대상이 된 것 28개, 못 한 것 0개. 쟁점 34개(법원 결론 없음 2) 중 반대 목표를 시도한 쟁점 32개, 시도한 목표 95개, 걸린 목표 0개, 대조군 4/19.

못 한 갈래(없음): —

걸린 목표 없음. 대조군 4/19로 탐색이 약하다. `Exempt`는 `¬ Excluded`를 요구한다(읽음).

### pit_onehouse

규칙 정의·생성자 43개 중 증명에 쓰여 시험 대상이 된 것 42개, 못 한 것 1개. 쟁점 121개(법원 결론 없음 11) 중 반대 목표를 시도한 쟁점 110개, 시도한 목표 872개, 걸린 목표 10개, 대조군 20/68, 시간 초과 14.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Luxury`

`TempOk`는 알려진 오류로 두고 손 시험에서 뺐다(2007구단8082, 94구20398은 TempOk·그 기간 규칙 사건이라 시험하지 않음. 자동 탐색은 TempOk를 막지 않았으나 걸린 것 중 TempOk에 기댄 결론은 없다).
걸림 10건은 (마): `PeriodOk`, `HighPrice`, `WholeHouse`는 요건 하나다.
손 시험: **2007누12851에서 `¬ OneHouse w`가 증명되지만 (마)**. 이 판결은 상고심 2007두26544에서 파기됐고(원문 확인: 원심 표시 서울고법 2007누12851) 규칙은 상고심 법리를 따른다. 대장에는 `rule_conflict`로 이미 적혀 있다. 2014구단55505(`rule_conflict`)의 `OneHouse w`는 자동 탐색에서 안 나왔다(전제가 다른 세대원 자산의 부재를 말하지 않는다).

#### 재현: pit_onehouse 2007누12851 (마)

`oh.lean`:

```lean
import VerifiedJudgeKr.PIT.OneHouse.Cases.C2007Nu12851
open VJK.PIT.OneHouse

/- 2007누12851(원심급). 이 판결의 결론: 비과세(exempt). 대장 전제에서 ¬ OneHouse w 가 나온다. -/
theorem opp_2007Nu12851 (w : World) (hf : Cases.C2007Nu12851.I2.Findings w) : ¬ OneHouse w := by
  intro h
  have c3 : Counts w { owner := .spouse, how := .atMarriage, acquired := some 20000915, disposed := some 20030306 } := by
    refine ⟨Or.inr (Or.inl rfl), trivial, ?_⟩
    intro t ht
    rw [hf.f5] at ht; cases ht
    simp [Holding.heldAt]
  have c4 : Counts w { owner := .spouse, how := .atMarriage, acquired := some 20011227 } := by
    refine ⟨Or.inr (Or.inl rfl), trivial, ?_⟩
    intro t ht
    rw [hf.f5] at ht; cases ht
    simp [Holding.heldAt]
  rcases h.2.1 with a | ⟨o, ⟨_, _, uniq⟩, _⟩
  · exact a _ hf.f10 c3
  · have e3 := uniq _ hf.f10 c3
    have e4 := uniq _ hf.f11 c4
    have := e3.trans e4.symm
    simp at this

#print axioms opp_2007Nu12851
```

명령 `lake env lean oh.lean` 의 출력 원문:

```
'opp_2007Nu12851' depends on axioms: [propext]
```


### nts39

규칙 정의·생성자 43개 중 증명에 쓰여 시험 대상이 된 것 41개, 못 한 것 2개. 쟁점 125개(법원 결론 없음 12) 중 반대 목표를 시도한 쟁점 113개, 시도한 목표 307개, 걸린 목표 0개, 대조군 23/79.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `KosdaqOut`, `KospiOut`

걸린 목표 없음. 대조군 23/79로 탐색이 약하다. `Liable39`는 제외 사유를 본문에서 뺀다(읽음).

### gift45

규칙 정의·생성자 18개 중 증명에 쓰여 시험 대상이 된 것 18개, 못 한 것 0개. 쟁점 138개(법원 결론 없음 18) 중 반대 목표를 시도한 쟁점 120개, 시도한 목표 638개, 걸린 목표 79개, 대조군 49/64.

못 한 갈래(없음): —

**반대 증명 3건.** 규칙 `Target`·`Deemed`(`VerifiedJudgeKr/Gift/NomineeTrust/Rules.lean`). 셋 다 **이미 알려짐**(대장 `rule_conflict`·`rule_gap`, `ledger_gaps.txt`).

1. 86누486, 원인 판례 충돌. 법원은 골프회원권의 회원명부 등재에 증여의제를 적용했으나, 규칙은 뒤의 판례(86누341, 88누2755)를 따라 계약상 장부 채권을 대상에서 빼므로 `¬ Deemed w`가 나온다.
   - 판결 원문: 회원명부에 부사장 명의로 등재한 이상 적용이 배제될 수 없다고 했다. 86누341·88누2755 원문은 읽지 않았다.
   - 조문: 구 상속세법 제32조의2는 확인 못 함(legalize-kr에 구 상속세법이 없다는 handoff 기록을 따름).
   - 고칠 방향: 사람이 어느 판례를 따를지 정한다. `Target`을 쓰는 증명 25건 + 부분 30건.
2. 88누3925, 원인 (나). 법원은 명의자에게 소유권을 행사할 기회가 전혀 없었던 연속 등기에는 적용하지 않는다고 했다. 이 배제 사유가 없어 `Deemed w`가 나온다.
   - 조문: 당시 구 상속세법은 확인 못 함. 판결은 입법취지에서 끌어낸 법리로 설시한다.
3. 2019두36971-3, 원인 (나). 이미 증여의제 대상이 된 주식이 그대로 남아 있으면 다시 의제하지 않는다는 법리가 `Repeated`에 없어 `Deemed w`가 나온다.
   - 조문(2010. 12. 27. 판 상속세 및 증여세법 제45조의2, legalize-kr `722e83ae02b`): 이런 제외는 적혀 있지 않다. 판례 법리다.
- 고칠 방향(2, 3): 두 배제 사유를 판단 항목으로 두고 `Deemed`에 그 부정을 요구한다. `Deemed`를 말하는 증명 25건 + 부분 3건.

**(라) 3건.** 2011두181-1·89누7443-1은 `Excepted w ∧ Deemed w`가 함께 증명된다(`Deemed`는 본문 요건만 담는다고 주석에 있음). 90누1441-1은 법원이 "조세회피 목적이 있었다고 단정할 수 없다"고만 해 대장에 단서 전제가 없고 `Deemed w`만 나온다.

그 밖의 걸림: 증여의제 사건의 `¬ Neglect`·`¬ NameLent`(다른 유형이거나 1번과 같은 원인), 비의제 사건의 `Recorded`·`NewTrust`(요건 하나)는 (마).

#### 재현: gift45 88누3925, 2019두36971-3과 (라) 3건

`gift45b.lean`:

```lean
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C88Nu3925
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C2019Du36971
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C2011Du181
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C89Nu7443
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C90Nu1441
open VJK.Gift.NomineeTrust

/- (나) 법원: 비의제(notDeemed). 배제 법리가 규칙에 없어 Deemed w 만 나온다. -/
theorem opp_88Nu3925 (w : World) (hf : Cases.C88Nu3925.I1.Findings w)
    (ha : Cases.C88Nu3925.I1.Assessments w) : Deemed w :=
  deemed_of_nameLent w (Cases.C88Nu3925.I1.partial_holding w hf ha)

theorem opp_2019Du36971_3 (w : World) (hf : Cases.C2019Du36971.I3.Findings w)
    (ha : Cases.C2019Du36971.I3.Assessments w) : Deemed w := by
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

/- (라) 본문 요건은 성립한다. 법원의 비의제 사유는 단서(조세회피 목적 없음)다. -/
theorem opp_2011Du181 (w : World) (hf : Cases.C2011Du181.I1.Findings w)
    (ha : Cases.C2011Du181.I1.Assessments w) : Excepted w ∧ Deemed w := by
  refine ⟨Cases.C2011Du181.I1.holding w hf ha, Or.inl ⟨?_, ?_, ?_, ha.a2⟩⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

theorem opp_89Nu7443 (w : World) (hf : Cases.C89Nu7443.I1.Findings w)
    (ha : Cases.C89Nu7443.I1.Assessments w) : Excepted w ∧ Deemed w := by
  refine ⟨Cases.C89Nu7443.I1.holding w hf ha, Or.inl ⟨?_, ?_, ?_, ha.a1⟩⟩
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Target, hf.f4, Lacks, hf.f1, hf.f3]
  · simp [Recorded, hf.f5]

/- (라) 법원은 "조세회피 목적이 있었다고 단정할 수 없다"고만 해 대장에 단서 전제가 없다. -/
theorem opp_90Nu1441 (w : World) (hf : Cases.C90Nu1441.I1.Findings w)
    (ha : Cases.C90Nu1441.I1.Assessments w) : Deemed w :=
  deemed_of_nameLent w (Cases.C90Nu1441.I1.partial_holding w hf ha).1

#print axioms opp_88Nu3925
#print axioms opp_2019Du36971_3
#print axioms opp_2011Du181
#print axioms opp_89Nu7443
#print axioms opp_90Nu1441
```

명령 `lake env lean gift45b.lean` 의 출력 원문:

```
'opp_88Nu3925' depends on axioms: [propext]
'opp_2019Du36971_3' depends on axioms: [propext]
'opp_2011Du181' depends on axioms: [propext]
'opp_89Nu7443' depends on axioms: [propext]
'opp_90Nu1441' depends on axioms: [propext]
```

#### 재현: gift45 86누486

`gift45.lean`:

```lean
import VerifiedJudgeKr.Gift.NomineeTrust.Cases.C86Nu486
open VJK.Gift.NomineeTrust

/- 86누486. 법원: 증여의제 적용(deemed). 대장 전제에서 ¬ Deemed w 가 나온다. -/
theorem opp_86Nu486 (w : World) (hf : Cases.C86Nu486.I1.Findings w) : ¬ Deemed w := by
  intro d
  rcases d with d | d | d
  · have t := d.2.1
    simp [Target, hf.f3] at t
  · have r := d.2.2.1
    simp [hf.f4] at r
  · have l := d.1
    simp [Lacks, hf.f1, hf.f2] at l

#print axioms opp_86Nu486
```

명령 `lake env lean gift45.lean` 의 출력 원문:

```
'opp_86Nu486' depends on axioms: [propext]
```


### acq10

규칙 정의·생성자 43개 중 증명에 쓰여 시험 대상이 된 것 29개, 못 한 것 14개. 쟁점 59개(법원 결론 없음 4) 중 반대 목표를 시도한 쟁점 55개, 시도한 목표 1035개, 걸린 목표 4개, 대조군 21/22.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `AppraisalBarred`, `CostLawful`, `CostOmitted`, `DefaultBaseBarred`, `DefaultBaseOk`, `InstallmentBarred`, `NewBase`, `NewBaseBarred`, `NewBaseOk`, `NewCovered`, `NewRegime`, `NonCorp`, `ShareholderBarred`, `StdYearBarred`

걸림 4건(`CostBarredOn w .change`)은 (마): 근거 하나가 아니라는 뜻이다.
갈래 충돌(월드 증인): `ActualBaseOk`·`DefaultBaseBarred`는 제5항 괄호의 제외 사유(`Para5Excluded`)를 빼지 않아, 같은 world에서 `ActualBaseOk ∧ ActualBaseBarred`, `DefaultBaseOk ∧ DefaultBaseBarred`가 성립한다. 원인 (나), **이미 알려짐**(`docs/acq10/rules_notes.md` 29행·92행). 대장 사건(2013두11680, 2002두240)의 전제만으로는 `ActualBaseOk`가 안 나왔다. `ActualBaseOk`를 쓰는 증명 1건, `DefaultBaseBarred` 0건. 제5항 괄호 조문 원문은 이번에 다시 읽지 않았다.
고칠 방향: 두 술어에 `¬ Para5Excluded w`(와 단순교환)를 요구한다.

#### 재현: acq10 (갈래 충돌, 사건 아님)

> **표시:** 아래 반대 증명은 fa30bef1 기준이며 그 뒤 규칙 고침으로 지금 Rules에서는 컴파일되지 않는다.

`acq10.lean`:

```lean
import VerifiedJudgeKr.LocalTax.AcqBase.Rules
open VJK.LocalTax.AcqBase

/- 2005년 증여 취득, 법인장부로 가격이 증명됨. 제5항 괄호(무상취득)의 제외 사유가 있다. -/
def wd : World :=
  { World.base with
    lawBefore := some 9302, cause := some .gift, corpBooks := some true, booksProve := True
    basis := some .reported, reportedAmt := some 200, standardAmt := some 100 }
def wa : World := { wd with basis := some .actual }

theorem defaultClash : DefaultBaseOk wd ∧ DefaultBaseBarred wd := by
  have hp : Para5 wd := ⟨by simp [OldRegime, lawOff, wd], .corpBooks, by simp [GroundMet, lawOn, wd]⟩
  refine ⟨⟨by simp [OldRegime, lawOff, wd], ⟨.reported, rfl, 200, 100, rfl, rfl, by decide⟩,
    Or.inr (Or.inl (Or.inl ⟨by simp [lawOn, wd], Or.inl rfl⟩))⟩, Or.inl rfl, hp⟩

theorem actualClash : ActualBaseOk wa ∧ ActualBaseBarred wa := by
  have hp : Para5 wa := ⟨by simp [OldRegime, lawOff, wa, wd], .corpBooks, by simp [GroundMet, lawOn, wa, wd]⟩
  refine ⟨⟨rfl, hp⟩, by simp [OldRegime, lawOff, wa, wd], rfl,
    Or.inr (Or.inl (Or.inl ⟨by simp [lawOn, wa, wd], Or.inl rfl⟩))⟩

#print axioms defaultClash
#print axioms actualClash
```

명령 `lake env lean acq10.lean` 의 출력 원문:

```
'defaultClash' depends on axioms: [propext]
'actualClash' depends on axioms: [propext]
```


### pit96

규칙 정의·생성자 58개 중 증명에 쓰여 시험 대상이 된 것 57개, 못 한 것 1개. 쟁점 146개(법원 결론 없음 14) 중 반대 목표를 시도한 쟁점 132개, 시도한 목표 516개, 걸린 목표 6개, 대조군 18/41.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Has`

**반대 증명 1건(92누15352), 원인 (가). 이미 알려짐(대장 `rule_conflict`).** 규칙 `CeilingExceeded`·`Unlawful`(`VerifiedJudgeKr/PIT/Basis/Rules.lean`).
과세관청이 양도차익을 실지양도가액 범위로 줄여 과세한 처분을 법원은 적법하다고 했다. 규칙은 '과세한 차익'이 아니라 기준시가 차익(`standardGain`)만 봐서 `Unlawful w`를 낸다. 같은 판결 두 쟁점의 전제를 한 world에 놓으면 `Lawful ∧ Unlawful`이다.
- 판결 원문: 기준시가 차익이 실지양도가액을 넘어 그 범위 안에서 계산한 처분은 적법하다.
- 조문: 한도는 판결이 실질과세 원칙에서 끌어낸 법리다. 당시 조문은 확인 못 함.
- 고칠 방향: 처분이 실제 과세한 차익 필드를 두고 그것이 한도를 넘을 때만 `CeilingExceeded`.
- 기댄 증명: `CeilingExceeded`를 쓰는 증명 14건 + 부분 4건.
그 밖의 걸림 5건(`DealKind`, `¬ CeilingExceeded`, `¬ FilingGround`)은 요건 하나라 (마).

#### 재현: pit96 92누15352

> **표시:** 아래 반대 증명은 fa30bef1 기준이며 그 뒤 규칙 고침으로 지금 Rules에서는 컴파일되지 않는다.

`pit96.lean`:

```lean
import VerifiedJudgeKr.PIT.Basis.Cases.C92Nu15352
open VJK.PIT.Basis

/- 92누15352. 법원: 처분 적법. 같은 판결의 두 쟁점 전제를 한 world 에 놓으면 Lawful 과 Unlawful 이 함께 나온다. -/
theorem opp_92Nu15352 (w : World) (h1 : Cases.C92Nu15352.I1.Findings w)
    (a1 : Cases.C92Nu15352.I1.Assessments w) (h2 : Cases.C92Nu15352.I2.Findings w) :
    Lawful w ∧ Unlawful w := by
  refine ⟨Cases.C92Nu15352.I1.holding w h1 a1, ?_⟩
  unfold Unlawful
  rw [h2.f3]
  exact Or.inr (Or.inr (Or.inr (Or.inl h2.f1)))

#print axioms opp_92Nu15352
```

명령 `lake env lean pit96.lean` 의 출력 원문:

```
'opp_92Nu15352' depends on axioms: [propext, Quot.sound]
```


### inh60

규칙 정의·생성자 21개 중 증명에 쓰여 시험 대상이 된 것 18개, 못 한 것 3개. 쟁점 172개(법원 결론 없음 20) 중 반대 목표를 시도한 쟁점 152개, 시도한 목표 354개, 걸린 목표 4개, 대조군 8/41, 시간 초과 7.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Excluded`, `ExcludedValue`, `SmallLot`

걸림 4건은 (마): `HardToAssess`(2015두49986, 2015두53046, 2015두59303)는 법원도 시가를 곧바로 산정할 수 없다고 한 사건이고, `¬ HardToAssess`(83누480)는 법원 판단과 같다. 보험계약상 지위 평가 법리가 없는 것은 대장에 `rule_gap`으로 이미 있다. 대조군 8/41로 탐색이 약하다.

### inh13

규칙 정의·생성자 31개 중 증명에 쓰여 시험 대상이 된 것 21개, 못 한 것 10개. 쟁점 52개(법원 결론 없음 9) 중 반대 목표를 시도한 쟁점 43개, 시도한 목표 246개, 걸린 목표 2개, 대조군 21/24.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `ExcessIgnoredWrongly`, `FloorOff`, `GiftExcluded`, `Net`, `Since10366`, `Since5193`, `Since7010`, `SmallShortfall`, `ThresholdBase`, `verIn`

걸림 2건은 (마): 2005두13148 `ResidentDeduction`(법원도 공제 대상이라 함), 97누5480 `Presumed`(금액 일부만 위법). 둘 다 대장에 `rule_gap`으로 이미 있다.
`Presumed`는 `SmallShortfall`을, `GiftAdded`는 `GiftExcluded`를 빼지 않는다고 주석에 적혀 있다(읽기만, 증명 안 함).

### gift35

규칙 정의·생성자 34개 중 증명에 쓰여 시험 대상이 된 것 26개, 못 한 것 8개. 쟁점 27개(법원 결론 없음 4) 중 반대 목표를 시도한 쟁점 23개, 시도한 목표 98개, 걸린 목표 0개, 대조군 10/18.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `Amount1`, `Amount3`, `AmountGap`, `Art19`, `HighOnMarket`, `HighOnPrice`, `RatioGap`, `StakeOk`

걸린 목표 없음. `Taxable`은 `Excepted`를 빼지 않는다(읽기만).

### gift44

규칙 정의·생성자 27개 중 증명에 쓰여 시험 대상이 된 것 13개, 못 한 것 14개. 쟁점 14개(법원 결론 없음 2) 중 반대 목표를 시도한 쟁점 12개, 시도한 목표 29개, 걸린 목표 2개, 대조군 11/11.

못 한 갈래(대장의 어떤 증명항도 쓰지 않아 짝지을 사건이 없음): `BelowAmount`, `ConsiderationShown`, `DisposalExempt`, `Excluded44`, `ExplainedOut`, `FullyProven`, `FundOut`, `IncomeTaxExceeds`, `Law1999On`, `NewAct`, `SafeHarbor`, `decreeHas`, `lawHas`, `lawLacks`

**2쟁점에서 `Presumed44 w`가 나오지만 (라).** 법원은 양도 자체가 없다고(`NoTransfer`) 했고, `Presumed44`는 주석상 예외를 넣지 않은 본문 요건이다. `rules.json`의 lawful 목표가 본문 요건뿐이라 목표가 약하다. `Presumed44`를 결론으로 삼은 증명 1건. 87누95·88누10916 판결 원문과 구 상속세법(legalize-kr에 없음)은 확인하지 않았다.

#### 재현: gift44 (라)

`gift44.lean`:

```lean
import VerifiedJudgeKr.Gift.Presumption.Cases.C87Nu95
import VerifiedJudgeKr.Gift.Presumption.Cases.C88Nu10916
open VJK.Gift.Presumption

/- 두 사건 모두 법원: 증여추정 처분이 위법(unlawful). 대장은 NoTransfer w 를 증명했다. 본문 요건 Presumed44 w 도 나온다. -/
theorem opp_87Nu95 (w : World) (hf : Cases.C87Nu95.I1.Findings w)
    (ha : Cases.C87Nu95.I1.Assessments w) : NoTransfer w ∧ Presumed44 w :=
  ⟨Cases.C87Nu95.I1.holding w hf ha, Or.inl ⟨hf.f4, by simp [hf.f2, SpouseOrLineal]⟩⟩

theorem opp_88Nu10916 (w : World) (hf : Cases.C88Nu10916.I1.Findings w) :
    NoTransfer w ∧ Presumed44 w :=
  ⟨Cases.C88Nu10916.I1.holding w hf, Or.inl ⟨hf.f6, by simp [hf.f5, SpouseOrLineal]⟩⟩

#print axioms opp_87Nu95
#print axioms opp_88Nu10916
```

명령 `lake env lean gift44.lean` 의 출력 원문:

```
'opp_87Nu95' does not depend on any axioms
'opp_88Nu10916' depends on axioms: [propext]
```


## 부록: 탐색 전술

판례마다 아래 꼴의 정리를 만들어 시험했다(`G`는 다른 결론의 목표, `set_option maxHeartbeats 100000`).

```lean
theorem t (w : World) (hf : Findings w) (ha : Assessments w) : G := by
  cases w; cases hf; cases ha; try simp only at *
  try subst_vars
  try dsimp only at *
  opp
```

`opp`(파일 앞에 `import Lean`이 필요, 판례 모듈이 이미 가져온다):

```lean
open Lean Meta Elab Tactic

namespace Opp
/-- 가설을 연언·존재·선언지로 분해한다(선언지는 목표를 나눈다). -/
partial def destruct (g : MVarId) (fuel : Nat) : MetaM (List MVarId) := g.withContext do
  if fuel = 0 then return [g]
  for d in (← getLCtx) do
    if d.isImplementationDetail then continue
    let t ← instantiateMVars d.type
    unless (← isProp t) do continue
    if t.isForall then continue
    if (← withReducible (whnfR t)).isAppOf ``Eq then continue
    if t.isAppOf ``LE.le || t.isAppOf ``LT.lt || t.isAppOf ``Ne then continue
    let w ← whnf t
    if w.isAppOf ``And || w.isAppOf ``Exists || w.isAppOf ``Or || w.isConstOf ``False || (w.isAppOf ``List.Mem && (w.getAppArgs[w.getAppNumArgs-2]!).isFVar) then
      let g' ← g.replaceLocalDeclDefEq d.fvarId w
      let subs ← g'.cases d.fvarId
      let mut out := []
      for s in subs do out := out ++ (← destruct s.mvarId (fuel-1))
      return out
    -- Option 변수에 막힌 match 는 그 변수를 경우 나눔
    if w.getAppFn.isConst then
      for x in (Lean.collectFVars {} w).fvarIds do
        let xt ← whnf (← x.getType)
        if xt.isAppOf ``Option then
          if (← getEnv).find? w.getAppFn.constName! matches some (.recInfo _) then
            let subs ← g.cases x
            let mut out := []
            for s in subs do out := out ++ (← destruct s.mvarId (fuel-1))
            return out
  return [g]

def tryTac (g : MVarId) (stx : Syntax) : TacticM (Option (List MVarId)) := do
  let s ← saveState
  try
    let gs ← Tactic.run g (withoutRecover (evalTactic stx))
    return some gs
  catch _ => s.restore; return none

partial def dfs (budget : IO.Ref Nat) (depth : Nat) (goals : List MVarId) (defers : Nat := 0) : TacticM Bool := do
  match goals with
  | [] => return true
  | g :: rest =>
    if (← g.isAssigned) then return (← dfs budget depth rest)
    if depth = 0 then return false
    let n ← budget.get
    if n = 0 then return false
    budget.set (n-1)
    g.withContext do
    let attempt (act : TacticM (Option (List MVarId))) : TacticM Bool := do
      let s ← saveState
      try
        match (← act) with
        | some gs => if (← dfs budget (depth-1) (gs ++ rest)) then return true else s.restore; return false
        | none => s.restore; return false
      catch _ => s.restore; return false
    let t ← instantiateMVars (← g.getType)
    -- 가설
    for d in (← getLCtx) do
      if d.isImplementationDetail then continue
      unless (← isProp d.type) do continue
      if (← attempt (do if (← isDefEq d.type t) then g.assign d.toExpr; return some [] else return none)) then return true
    let isRel := t.isAppOf ``Nat.le || t.isAppOf ``Nat.lt || t.isAppOf ``Eq || t.isAppOf ``LE.le || t.isAppOf ``LT.lt || t.isAppOf ``Ne || t.isAppOf ``GE.ge || t.isAppOf ``GT.gt || t.isAppOf ``Membership.mem
    if t.isAppOf ``Membership.mem then
      if (← attempt (do some <$> g.apply (← mkConstWithFreshMVarLevels ``List.Mem.head))) then return true
      return (← attempt (do some <$> g.apply (← mkConstWithFreshMVarLevels ``List.Mem.tail)))
    let defer : TacticM Bool := do
      if rest.isEmpty || defers ≥ rest.length + 1 then return false
      let s ← saveState
      if (← dfs budget depth (rest ++ [g]) (defers+1)) then return true else s.restore; return false
    if isRel then
      if t.hasExprMVar && !(t.isAppOf ``Eq) then return (← defer)
      if (← attempt (do g.refl; return some [])) then return true
      unless t.hasExprMVar do
        if (← attempt (tryTac g (← `(tactic| first | decide | omega | (simp_all <;> done) | (simp_all <;> omega))))) then return true
      return false
    if t.isForall then
      return (← attempt (do
        let (_, g1) ← g.intro1P
        let subs ← destruct g1 12
        let mut left := []
        for s in subs do
          unless (← s.isAssigned) do
            left := left ++ [s]
        return some left))
    -- 한 단계씩 펼쳐 비교·등식이 드러나면 위 갈래에서 처리한다
    let mut w ← whnfCore t
    if w == t then
      if let .const nm _ := t.getAppFn then
        if !(nm == ``And || nm == ``Or || nm == ``Exists || nm == ``True || nm == ``False) then
          if let some u ← unfoldDefinition? t then w ← whnfCore u
    if w != t then
      if t.hasExprMVar && w.getAppFn.isConst then
        match (← getEnv).find? w.getAppFn.constName! with
        | some (.recInfo _) => return (← defer)
        | _ => pure ()
      let w' := w
      return (← attempt (do let g' ← g.change w'; return some [g']))
    if w.isForall then
      return (← attempt (do let (_, g1) ← g.intro1P; return some [g1]))
    if w.isConstOf ``True then
      g.assign (mkConst ``True.intro); return (← dfs budget depth rest)
    if w.isConstOf ``False then
      -- 부정 가설을 적용해 모순을 찾는다
      for d in (← getLCtx) do
        if d.isImplementationDetail then continue
        unless (← isProp d.type) do continue
        let dt ← whnf d.type
        unless dt.isForall do continue
        if (← attempt (do some <$> g.apply d.toExpr)) then return true
      return (← attempt (tryTac g (← `(tactic| first | contradiction | omega | (simp_all <;> done) | (simp_all <;> omega)))))
    match w.getAppFn with
    | .const nm _ =>
      match (← getConstInfo nm) with
      | .inductInfo iv =>
        let g' ← g.change w
        for c in iv.ctors do
          if (← attempt (do some <$> g'.apply (← mkConstWithFreshMVarLevels c))) then return true
        return false
      | _ => if t.hasExprMVar then return (← defer) else return false
    | .fvar _ =>
      for d in (← getLCtx) do
        if d.isImplementationDetail then continue
        unless (← isProp d.type) do continue
        if (← attempt (do some <$> g.apply d.toExpr)) then return true
      return false
    | _ => return false

elab "opp" : tactic => do
  let mut gs := []
  for g in (← getGoals) do gs := gs ++ (← destruct g 12)
  setGoals gs
  let budget ← IO.mkRef 20000
  unless (← dfs budget 60 gs) do throwError "opp: not found"
  setGoals []
end Opp
```
