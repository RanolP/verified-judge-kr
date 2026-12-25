# 반대 결론 시험 (19개 영역, 기준 커밋 f0cf5618)

`Rules.lean`의 규칙이 법원과 반대되는 결론도 증명하는지 시험했다. 고친 것은 없다.

## 요약

- 법원과 반대인 결론(또는 법원이 배척한 결론)이 대장 전제에서 나온 사건은 11건이다: vat6 4, ntc9 3, vat17 2, pit94 1, acq7 1(조건부). 코드는 각 영역 절에 있다. vat6 95누12132-2, acq7 2015두52296-3은 대장에 없는 사실이나 가정을 더한 **조건부**다.
- 11건 모두 주석·rules_notes.md·ledger_gaps.txt에 관련 공백이나 설계가 이미 적혀 있다. 기록에 없던 종류의 틀린 규칙은 찾지 못했다. 다만 "목표로 쓰지 않는다"고만 적은 `¬ BusinessTransfer`가 실제 사건 2건에서 증명되는 것은 이번에 확인했다.
- 증명된 쟁점의 목표를 **논리적으로 부정**한 명제는 같은 전제에서 나올 수 없다(각 사건 파일의 `consistent`가 모델을 보인다). 반대 결론은 미증명·부분 증명 쟁점, 다른 술어로 적은 목표, 전제 합치기에서만 나올 수 있다.
- 증명이 안 나온 것은 규칙이 맞다는 증거가 아니다. "시도한 방법으로는 안 나왔다"는 뜻이다.

## 반대 증명 11건과 코드·출력의 대응

사건마다 따로 된 theorem이 있다. 코드와 출력 원문은 해당 영역 절의 "재현 R*"에 있고, 아래 "출력의 줄"은 그 출력 원문에서 그 theorem의 줄이다(`exit 0`).

| # | 영역 | 사건·쟁점 | 코드 | theorem | 출력의 줄 | 비고 |
|---|---|---|---|---|---|---|
| 1 | vat6 | 2006두17895-1 | R1 | `c2006du17895_not_transfer` | `'VJK.VAT.Supply.c2006du17895_not_transfer' depends on axioms: [propext, Quot.sound]` |  |
| 2 | vat6 | 97누3224-1 | R1 | `c97nu3224_not_excluded` | `'VJK.VAT.Supply.c97nu3224_not_excluded' depends on axioms: [propext, Quot.sound]` |  |
| 3 | vat6 | 95누12132-2 | R2 | `c95nu12132_both` | `'VJK.VAT.Supply.c95nu12132_both' depends on axioms: [propext, Quot.sound]` | 조건부 |
| 4 | vat6 | 90누7104-1 | R6 | `c90nu7104_supplied` | `'VJK.VAT.Supply.c90nu7104_supplied' depends on axioms: [propext, Quot.sound]` |  |
| 5 | ntc9 | 2008두5773-1 | R8 | `c2008du5773_defective` | `'VJK.NTS.Notice.c2008du5773_defective' depends on axioms: [propext]` |  |
| 6 | ntc9 | 92누13981-1 | R8 | `c92nu13981_defective` | `'VJK.NTS.Notice.c92nu13981_defective' depends on axioms: [propext]` |  |
| 7 | ntc9 | 2010두12347-1 | R8 | `c2010du12347_defective` | `'VJK.NTS.Notice.c2010du12347_defective' depends on axioms: [propext]` |  |
| 8 | vat17 | 2000두8097-1 | R5 | `c2000du8097_barred` | `'VJK.VAT.InputTax.c2000du8097_barred' depends on axioms: [propext]` |  |
| 9 | vat17 | 2001두8964-1 | R5 | `c2001du8964_barred` | `'VJK.VAT.InputTax.c2001du8964_barred' depends on axioms: [propext]` |  |
| 10 | pit94 | 97누17674-1 | R3 | `c97nu17674_taxable` | `'VJK.PIT.CapitalAsset.c97nu17674_taxable' depends on axioms: [propext, Quot.sound]` |  |
| 11 | acq7 | 2015두52296-3 | R4 | `c2015du52296_liable` | `'VJK.LocalTax.Acquisition.c2015du52296_liable' depends on axioms: [propext]` | 조건부 |

## 서로 부딪치는 규칙 갈래 (같은 사실에서 둘 다 선다)

| 영역 | 갈래 | 재현 | 상태 |
|---|---|---|---|
| vat6 | `ClosureSupply` ↔ `Supplied ∧ CausedBeforeClosure` | R2 | 법원은 배타적이라 함. 알려진 공백 |
| ntc9 | `Defective` ↔ `PriorCured` | R8 | 알려진 설계(예외를 따로 둠) |
| vat17 | `Barred` ↔ `Excused` | R5 | 알려진 설계(`Barred`는 단서를 안 봄) |
| pit88 | `Transfer` ↔ `¬ TransferPre2011` | R7 | 알려진 설계(시대별 법리, 날짜로 고르지 않음) |
| pit94 | `Taxable` ↔ `BusinessExcluded` | R3 | 예외가 결론 술어에 없음 |
| pit101 | `Denied` ↔ `Excepted` | R9 | 알려진 설계 |

## 방법

세 가지 자동 탐색을 모든 쟁점에 돌리고, 나온 것만 판결 원문·조문과 대조했다. 탐색 대상 명제는 `rules.json`의 반대 방향 목표와, 법원 방향이 `¬ X`일 때의 `X`다.

1. **전제 탐색**: 그 쟁점의 findings·assessments(및 같은 판결의 쟁점을 합친 것)를 가정하고 `simp`/`simp_all`로 증명 시도. 합친 가정에서 `False`가 나오면 버렸다.
2. **생성자 탐색**: `inductive` 규칙은 `simp`가 못 만들어, 생성자를 되짚어 적용하는 전술로 그 쟁점의 전제만 시험했다(합친 전제는 안 했다).
3. **폐세계 모델**: 대장의 `model`(미기록 사실은 거짓·기본값)에서 긍정 목표가 서는지 `simp`로 확인. 여기서만 나온 것은 증명으로 세지 않고, 미기록 사실 탓인지 손으로 갈랐다. 생성자가 필요한 규칙은 이 방법으로 못 시험했다.

"시험한 갈래"는 `Rules.lean`의 `World`에 관한 `Prop` 선언(`def`·`inductive`) 가운데, 그 선언이 (다른 선언을 거쳐) 읽는 필드를 전제로 가진 쟁점이 있어 1~3의 대상이 된 것이다. `match`의 가지 하나하나나 선언 안의 선언지를 따로 세지 않았고, 갈래마다 손으로 사건을 고른 것이 아니다. 느슨한 기준이다.

"양성 대조"는 같은 자동 탐색이 이미 증명된 법원 결론을 다시 증명한 비율이다. 낮은 영역(vat3, nts81, prop107)은 "안 나왔다"의 힘이 약하다. nts48은 증명된 쟁점이 없어 대조할 수 없다. 탐색 스크립트는 레포에 넣지 않았다.

커밋은 영역마다 하나지만, 탐색 자체는 19개 영역을 한꺼번에 돌린 뒤 영역별로 적었다.

## 영역별 표

| 영역 | 규칙 갈래 | 시험한 갈래 | 시험한 쟁점 | 전제 없는 쟁점 | 양성 대조 | 반대 증명 |
|---|---|---|---|---|---|---|
| vat17 | 21 | 20 | 53 | 23 | 18/19 | 2 (마 1, 라 1) |
| vat21 | 12 | 12 | 21 | 6 | 13/13 | 0 |
| vat29 | 8 | 8 | 31 | 64 | 26/26 | 0 |
| vat6 | 16 | 15 | 116 | 3 | 26/27 | 4 (나 3, 사람이 정할 것 1) |
| ntc9 | 12 | 12 | 42 | 10 | 27/29 | 3 (나) |
| vat3 | 8 | 8 | 36 | 0 | 1/3 | 0 |
| vat26 | 38 | 38 | 93 | 6 | 40/40 | 0 |
| acq7 | 19 | 19 | 109 | 8 | 50/52 | 1 (가/나, 조건부) |
| nts48 | 8 | 6 | 40 | 19 | 0/0 | 0 |
| nts81 | 24 | 23 | 42 | 0 | 8/18 | 0 |
| ltx106 | 20 | 20 | 23 | 4 | 13/15 | 0 |
| prop107 | 10 | 10 | 29 | 4 | 7/13 | 0 |
| adm19 | 13 | 13 | 40 | 4 | 34/35 | 0 |
| nts22 | 34 | 34 | 35 | 7 | 26/30 | 0 |
| nts15 | 10 | 10 | 86 | 34 | 35/36 | 0 |
| nts47 | 18 | 18 | 57 | 13 | 30/30 | 0 |
| pit94 | 18 | 18 | 17 | 1 | 4/4 | 1 (나) |
| pit101 | 16 | 16 | 43 | 0 | 14/15 | 0 |
| pit88 | 9 | 9 | 73 | 14 | 57/59 | 0 |

## 확인 못 한 조문

- acq7 2015두52296: 상속일을 확인하지 않아 사건 당시 지방세법 판을 특정하지 못했다(2016-12-27 판만 읽음).
- ntc9, pit88, pit101: 원인이 판례 법리(치유, 시대별 법리, 목표 분류)여서 조문 연혁을 읽지 않았다.
- vat17 2000두8097: 85누398·2002두5771은 대장·규칙 주석의 설명에 기댔고 두 판결 원문은 읽지 않았다.
- 반대가 아니라고 가른 후보들은 대장 구절과 규칙 정의로 갈랐고, 대부분 판결 원문과 조문을 다시 읽지 않았다.

## 사람이 정할 것

1. vat17 2000두8097: 규칙이 사건 당시의 판례(85누398)를 따라야 하는가, 바뀐 법리만 담는가. pit88 `Transfer`/`TransferPre2011`도 같은 물음이다.
2. vat17 2001두8964: 사정 때문에 종전 운영자 명의를 적은 것이 시행령 제60조 제2항 제2호의 "착오"인가.
3. vat6 90누7104: 매매업자가 아닌 임대업자의 점포 양도가 재화의 공급인가(법원은 매매업자 여부만 판단).
4. vat6 95누12132: `heldAtClosure`를 물리적 보유로 읽을지.

## vat17 (VerifiedJudgeKr/VAT/InputTax/Rules.lean)

- 규칙 갈래 21개, 시험한 갈래 20개. 못 한 갈래: `NoDeemedProof` — 그 갈래가 읽는 `World` 필드를 전제로 가진 쟁점이 대장에 없다.
- 시험한 쟁점 53개(전제가 1개 이상). 전제가 없어 못 한 쟁점 23개.
- 양성 대조: 증명된 쟁점 19개 중 18개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 2 (마 1, 라 1)

대장 전제만으로 법원(공제)과 반대인 `Barred`가 나온 쟁점 2개. 둘 다 이미 알려진 것이다.

- **2000두8097-1** — `WrongPeriod`(Rules.lean:80, 과세기간 경과 후 교부). (마) 법원이 따른 85누398 법리를 2002두5771 전원합의체가 바꿨고 규칙은 바뀐 법리를 따른다. ledger_gaps.txt `rule_conflict`로 **이미 알려짐**. 고칠 방향: 사람이 정할 것(사건 당시 판례를 따를지).
- **2001두8964-1** — `FalseItem`(Rules.lean:96). (라) `Barred`는 단서를 보지 않는다(rules_notes.md, **이미 알려짐**). 판결 s9는 시행령 제60조 제2항 제2호(착오 기재 + 거래 확인)를 적용해 공제했다. 원문(2000-12-29 판 시행령)으로 제2호가 착오를 요건으로 함을 확인했다. 대장에는 `byMistake`가 없다. 종전 운영자 명의를 사정 때문에 적은 것이 "착오"인지는 사람이 정할 것이다(긍정: 법원이 제2호를 적용함. 부정: 판결이 든 경위는 알고 적은 것처럼 읽힘). 고칠 방향: 불공제 목표를 `Barred w ∧ ¬ Excused w` 꼴로.
- 갈래 충돌(R5의 `barred_and_excused`): `WrongPeriod`의 셋째 선언지(작성일자의 과세기간 ≠ 공급 과세기간)와 `SamePeriodConfirmed`가 같은 사실에서 함께 선다(`SamePeriodConfirmed`, Rules.lean:156).
- 기댄 증명: 목표가 `Barred w`인 증명 15개(그중 `WrongPeriod`를 쓴 것 4개).
- 반대가 아니라고 본 것: 2006두18522-2, 2009두1808-2의 `Barred`는 같은 판결 다른 쟁점(다른 거래)의 전제를 합쳤을 때만 나온다(마). 2010두7758, 2016두40986은 합친 전제가 모순이라 버렸다.
- **고치는 중** 2013두6527-1: 반대 결론은 나오지 않았다.

#### 재현 R5

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.VAT.InputTax.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R5.lean 으로 저장
lake env lean "$d/R5.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.VAT.InputTax.Rules
set_option linter.unusedVariables false
namespace VJK.VAT.InputTax

/-- 2000두8097-1(고치는 쟁점 아님): 대장 f1~f4, a1. 법원: 공제한다. -/
theorem c2000du8097_barred (w : World)
    (f1 : w.supplyPeriod = some 19951) (f2 : w.issuedAfterPeriod = some true)
    (f3 : w.issuedPeriod = some 19971) (f4 : w.supplied = some true) (a1 : w.confirmed) : Barred w := by
  have h : WrongPeriod w := Or.inl f2
  simp [Barred, h]

/-- 2001두8964-1: 대장 f1, f2, a1. 법원: 착오 예외로 공제한다. -/
theorem c2001du8964_barred (w : World)
    (f1 : Item.registrationNo ∈ w.differs) (f2 : w.supplied = some true) (a1 : w.confirmed) : Barred w := by
  have h : FalseItem w := Or.inr f1
  simp [Barred, h]

/-- 갈래 충돌: 작성일자는 다른 과세기간, 실제 작성은 같은 과세기간, 거래 확인. -/
theorem barred_and_excused (w : World)
    (s : w.supplyPeriod = some 19981) (wr : w.writtenPeriod = some 19982)
    (is : w.issuedPeriod = some 19981) (c : w.confirmed) : Barred w ∧ Excused w := by
  have hw : WrongPeriod w := Or.inr (Or.inr ⟨_, _, s, wr, by decide⟩)
  have he : SamePeriodConfirmed w := ⟨⟨_, s, is⟩, c⟩
  exact ⟨by simp [Barred, hw], by simp [Excused, he]⟩

#print axioms c2000du8097_barred
#print axioms c2001du8964_barred
#print axioms barred_and_excused
end VJK.VAT.InputTax
```

출력 원문:

```
'VJK.VAT.InputTax.c2000du8097_barred' depends on axioms: [propext]
'VJK.VAT.InputTax.c2001du8964_barred' depends on axioms: [propext]
'VJK.VAT.InputTax.barred_and_excused' depends on axioms: [propext]
exit 0
```

## vat21 (VerifiedJudgeKr/VAT/ZeroRate/Rules.lean)

- 규칙 갈래 12개, 시험한 갈래 12개. 못 한 갈래 없음.
- 시험한 쟁점 21개(전제가 1개 이상). 전제가 없어 못 한 쟁점 6개.
- 양성 대조: 증명된 쟁점 13개 중 13개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 영세율 쟁점 6개에서 `¬ GovSupply w`가 함께 나오지만, 법원은 다른 근거로 영세율을 인정했으므로 근거 하나의 부정은 반대 결론이 아니다(마).

## vat29 (VerifiedJudgeKr/VAT/TaxBase/Rules.lean)

- 규칙 갈래 8개, 시험한 갈래 8개. 못 한 갈래 없음.
- 시험한 쟁점 31개(전제가 1개 이상). 전제가 없어 못 한 쟁점 64개.
- 양성 대조: 증명된 쟁점 26개 중 26개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다.

- 미기록 사실을 거짓으로 둔 모델(폐세계)에서는 2019두58766-1, 2022두33149-1(법원: 제외)에 `Included w`가 선다. 공급 날짜·`settlementDiscount`가 대장에 없어 `DiscountExcluded`가 거짓이 된 결과라 반대 증명으로 세지 않는다(마). 제3자 대납과 직접 깎음을 가르지 못하는 공백은 ledger_gaps.txt에 **이미 알려짐**.
- 여러 쟁점 전제를 합친 `Included`/`¬ Included`(2022두49984-2 등)는 다른 금액의 사실이 섞인 것이다(마).

## vat6 (VerifiedJudgeKr/VAT/Supply/Rules.lean)

- 규칙 갈래 16개, 시험한 갈래 15개. 못 한 갈래: `DealerByCount` — 그 갈래가 읽는 `World` 필드를 전제로 가진 쟁점이 대장에 없다.
- 시험한 쟁점 116개(전제가 1개 이상). 전제가 없어 못 한 쟁점 3개.
- 양성 대조: 증명된 쟁점 27개 중 26개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 4 (나 3, 사람이 정할 것 1)

**① `BusinessTransfer`의 부정이 증명된다** (Rules.lean:174, `Excluded` 192) — 2006두17895-1, 97누3224-1. 법원은 둘 다 사업의 양도(공급 아님)라고 했는데 대장 전제만으로 `¬ BusinessTransfer`가 나온다(97누3224는 `¬ Excluded`까지).
- 원인 (나): 조문(당시 시행령 제17조 제2항. 1993·1997·2004년 판을 확인)은 빼고 승계해도 되는 것으로 미수금·미지급금(1999년부터 사업 무관 토지·건물)만 든다. 법원은 사업의 동일성이 유지되면 종업원·재고 일부를 빼도 인정했다. 그 법리가 규칙에 없는데 `def`라서 부정이 증명된다.
- **이미 알려짐**: Rules.lean 주석과 rules_notes.md 14행이 "충분조건이며 `¬ BusinessTransfer`는 목표로 쓰지 않는다"고 적었다. 다만 Lean이 막지는 않는다.
- 고칠 방향: 동일성 유지 평가 술어 갈래 추가. (처음 적었던 "`BusinessTransfer`를 생성자만 있는 `inductive`로 바꾸면 된다"는 제안은 틀렸다. `inductive` 명제도 어느 생성자의 조건도 서지 않음을 경우 분석(`cases`)으로 보이면 부정이 증명된다.)
- 기댄 증명: `BusinessTransfer`/`NotBusinessTransfer`/`Excluded`를 이름으로 쓰는 증명 3개(2002두8800-1, 2004두10593-1, 85누517-1). 셋은 `NotBusinessTransfer` 방향이다.

**② `ClosureSupply`와 폐업 전 공급이 함께 선다** (`ClosureSupply`, Rules.lean:202) — 95누12132-2. 법원은 잔존재화(법 제6조 제4항)가 아니라고 했다.
- 원인 (나): 폐업 전에 계약해 공급 중인 재화를 빼는 예외가 규칙에 없다. 법 제6조 제4항 문언에는 예외가 없고, 판결은 법 제9조·시행령 제21조 제1항 단서(폐업 뒤 도래하는 공급시기는 폐업일)에서 끌어냈다. 1992년 말 판 시행령 제21조를 확인했다.
- **조건부**: `heldAtClosure = true`는 대장에 없고 원문 s10(1992. 6. 13. 명도 > 폐업일 5. 29.)에서 더했다. "남아 있던 재화"를 물리적 보유로 읽은 것이다.
- **이미 알려짐**(ledger_gaps.txt 95누12132-2). 91누6221-2는 폐업 전에 공급이 끝났다고 판결이 말하므로 같은 구성을 하지 않았다.
- 고칠 방향: `ClosureSupply`에 `¬ CausedBeforeClosure w` 추가. 기댄 증명 1개(90누1960-1, rules_notes 56행).

**③ 90누7104-1** `Supplied`(Rules.lean:150) — 대장 전제만으로 법원(과세 위법)과 반대. ledger_gaps.txt `rule_conflict`로 **이미 알려짐**. 원인은 (마)/사람이 정할 것: 법원은 매매업자 여부만 판단했고 임대업 자산의 양도라는 점은 판단하지 않았다. `Supplied`를 쓰는 증명 15개.

반대가 아니라고 본 것: `¬ SelfSupply`/`¬ PersonalSupply`/`¬ BusinessGift`는 근거 하나의 부정(마). 2014두1956-4, 90누7104-2, 91누6221-2, 82누86-2의 `Supplied`/`SelfSupply`는 다른 쟁점 전제를 합친 것이다(마).

#### 재현 R1

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.VAT.Supply.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R1.lean 으로 저장
lake env lean "$d/R1.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.VAT.Supply.Rules
set_option linter.unusedVariables false
namespace VJK.VAT.Supply

/-- 2006두17895-1: 대장 findings f2~f4. 법원: 사업의 양도(공급 아님). -/
theorem c2006du17895_not_transfer (w : World)
    (f2 : w.transfereeSameBusiness = some true) (f3 : w.excluded = some [.employees])
    (f4 : w.date = 20040329) : ¬ BusinessTransfer w := by
  simp [BusinessTransfer, Omissible, f3]

/-- 97누3224-1: 대장 findings f2~f4. 법원: 사업의 양도(과세대상 아님). -/
theorem c97nu3224_not_excluded (w : World)
    (f2 : w.cause = some .inKind) (f3 : w.transfereeSameBusiness = some true)
    (f4 : w.excluded = some [.stock]) : ¬ Excluded w := by
  simp [Excluded, BusinessTransfer, Omissible, f2, f4]

#print axioms c2006du17895_not_transfer
#print axioms c97nu3224_not_excluded
end VJK.VAT.Supply
```

출력 원문:

```
'VJK.VAT.Supply.c2006du17895_not_transfer' depends on axioms: [propext, Quot.sound]
'VJK.VAT.Supply.c97nu3224_not_excluded' depends on axioms: [propext, Quot.sound]
exit 0
```

#### 재현 R2

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.VAT.Supply.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R2.lean 으로 저장
lake env lean "$d/R2.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.VAT.Supply.Rules
set_option linter.unusedVariables false
namespace VJK.VAT.Supply

/-- 95누12132: -1의 findings(f1~f7)와 -2의 findings(f2, f3). `held`만 원문(s10)에서 더했다:
폐업일 1992. 5. 29. 뒤인 1992. 6. 13.에 건물을 명도했다. 법원: 폐업 시 잔존재화(제6조 ④)가 아니다. -/
theorem c95nu12132_both (w : World)
    (biz : w.business = some .rental) (used : w.usedInBusiness = some true)
    (obj : w.object = some .building) (cause : w.cause = some .sale)
    (actor : w.actor = some .supplier) (date : w.date = 19910626)
    (closed : w.closedOn = some 19920529) (contract : w.contractedOn = some 19910626)
    (held : w.heldAtClosure = some true) :
    (Supplied w ∧ CausedBeforeClosure w) ∧ ClosureSupply w := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · simp [Supplied, Goods, AsBusiness, Transferred, TransferCause, biz, used, obj, cause, actor]
  · simp [CausedBeforeClosure, closed, contract]
  · simp [ClosureSupply, InputOk, biz, closed, held, date]

#print axioms c95nu12132_both
end VJK.VAT.Supply
```

출력 원문:

```
'VJK.VAT.Supply.c95nu12132_both' depends on axioms: [propext, Quot.sound]
exit 0
```

#### 재현 R6

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.VAT.Supply.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R6.lean 으로 저장
lake env lean "$d/R6.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.VAT.Supply.Rules
set_option linter.unusedVariables false
namespace VJK.VAT.Supply

/-- 90누7104-1: 대장 f1~f5. 법원: 부동산매매업자가 아니어서 과세가 위법하다. -/
theorem c90nu7104_supplied (w : World)
    (f1 : w.object = some .building) (f2 : w.cause = some .transfer)
    (f3 : w.business = some .rental) (f4 : w.usedInBusiness = some true)
    (f5 : w.actor = some .supplier) : Supplied w := by
  simp [Supplied, Goods, AsBusiness, Transferred, TransferCause, f1, f2, f3, f4, f5]

#print axioms c90nu7104_supplied
end VJK.VAT.Supply
```

출력 원문:

```
'VJK.VAT.Supply.c90nu7104_supplied' depends on axioms: [propext, Quot.sound]
exit 0
```

## ntc9 (VerifiedJudgeKr/NTS/Notice/Rules.lean)

- 규칙 갈래 12개, 시험한 갈래 12개. 못 한 갈래 없음.
- 시험한 쟁점 42개(전제가 1개 이상). 전제가 없어 못 한 쟁점 10개.
- 양성 대조: 증명된 쟁점 29개 중 27개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 3 (나)

**`Defective`는 치유를 보지 않는다** (Rules.lean:141, `def Defective`) — 2008두5773-1, 92누13981-1, 2010두12347-1. 법원은 치유되어 적법하다고 했는데 대장 전제만으로 위법 목표 `Defective w`가 나온다.
- 원인 (나): 치유(판례 법리) 예외가 결론 술어에 없다. 2008두5773 s18·s19에서 세율 누락과 원심의 치유 판단 유지를 확인했다. 앞의 둘은 `PriorCured`도 함께 선다(갈래 충돌). 2010두12347-1은 치유 자체를 규칙으로 못 끌어낸다.
- **이미 알려짐**: rules_notes.md 23·55행(치유는 본문 요건과 따로 둔 예외, 서로 반대인 쌍).
- 고칠 방향: 위법 목표를 `∃ i, Required w i ∧ i ∈ w.missing ∧ ¬ PriorCured w i` 꼴로.
- 기댄 증명: 목표에 `Defective`가 있는 증명 18개. 각 사건에 치유 사실이 있는지 사람이 볼 것(rules_notes.md 28행).

반대가 아니라고 본 것: 83누55-1의 `Defective`(법원은 당연무효가 아니라고 했을 뿐 흠은 인정, 마), 위법 사건의 `OmissionNotVoid`(취소사유라는 뜻이라 위법과 모순되지 않는다. rules.json에서 "적법" 쪽 목표로 분류된 것은 이 쟁점 밖에서는 약하다, 라), 적법 사건의 `¬ BasisByTotals` 등 근거 하나의 부정(마).

#### 재현 R8

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.NTS.Notice.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R8.lean 으로 저장
lake env lean "$d/R8.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.NTS.Notice.Rules

set_option linter.unusedVariables false
namespace VJK.NTS.Notice

/-- 2008두5773-1: 대장 findings f1~f3. 법원: 과세예고통지서로 치유되어 처분은 적법하다. -/
theorem c2008du5773_defective (w : World)
    (f1 : w.tax = some .local) (f2 : .rate ∈ w.missing)
    (f3 : (⟨.preNotice, [.base, .rate, .amount]⟩ : Doc) ∈ w.priorDocs) :
    Defective w ∧ PriorCured w .rate :=
  ⟨⟨.rate, .localBase _ f1 (Or.inr rfl), f2⟩, ⟨_, f3, Or.inl rfl, by simp⟩⟩

/-- 92누13981-1: 대장 findings f1~f3. 법원: 치유되어 적법하다. -/
theorem c92nu13981_defective (w : World)
    (f1 : w.tax = some .local) (f2 : .base ∈ w.missing ∧ .rate ∈ w.missing)
    (f3 : (⟨.preNotice, [.base, .rate, .basis]⟩ : Doc) ∈ w.priorDocs) :
    Defective w ∧ PriorCured w .base ∧ PriorCured w .rate :=
  ⟨⟨.rate, .localBase _ f1 (Or.inr rfl), f2.2⟩, ⟨_, f3, Or.inl rfl, by simp⟩,
    ⟨_, f3, Or.inl rfl, by simp⟩⟩

/-- 2010두12347-1: 대장 finding f1. 법원: 치유되어 적법하다(치유는 규칙 공백으로 미증명). -/
theorem c2010du12347_defective (w : World) (f1 : .basis ∈ w.missing) : Defective w :=
  ⟨.basis, .core _ (by decide), f1⟩

#print axioms c2008du5773_defective
#print axioms c92nu13981_defective
#print axioms c2010du12347_defective
end VJK.NTS.Notice
```

출력 원문:

```
'VJK.NTS.Notice.c2008du5773_defective' depends on axioms: [propext]
'VJK.NTS.Notice.c92nu13981_defective' depends on axioms: [propext]
'VJK.NTS.Notice.c2010du12347_defective' depends on axioms: [propext]
exit 0
```

## vat3 (VerifiedJudgeKr/VAT/Taxpayer/Rules.lean)

- 규칙 갈래 8개, 시험한 갈래 8개. 못 한 갈래 없음.
- 시험한 쟁점 36개(전제가 1개 이상). 전제가 없어 못 한 쟁점 0개.
- 양성 대조: 증명된 쟁점 3개 중 1개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다.

## vat26 (VerifiedJudgeKr/VAT/Exempt/Rules.lean)

- 규칙 갈래 38개, 시험한 갈래 38개. 못 한 갈래 없음.
- 시험한 쟁점 93개(전제가 1개 이상). 전제가 없어 못 한 쟁점 6개.
- 양성 대조: 증명된 쟁점 40개 중 40개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 면세 사건에서 나오는 `¬ …Exempt`류는 다른 면세 근거의 부정이다(마). 폐세계 모델에서 96누3463-1(법원: 과세)에 `Exempt w`가 서지만, 다툼인 `isAdvertisement`가 대장에 없어 거짓이 된 것이다(마, 광고 판단 공백은 **이미 알려짐**).

## acq7 (VerifiedJudgeKr/LocalTax/Acquisition/Rules.lean)

- 규칙 갈래 19개, 시험한 갈래 19개. 못 한 갈래 없음.
- 시험한 쟁점 109개(전제가 1개 이상). 전제가 없어 못 한 쟁점 8개.
- 양성 대조: 증명된 쟁점 52개 중 50개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 1 (가/나, 조건부)

**상속이면 언제나 취득** (`def Acquired`의 `.inheritance => True`, `PropertyLiable`; Rules.lean:190, `Void` 164) — 2015두52296-3. 법원은 명의신탁 보존등기가 무효라 상속인이 유치원 건물의 취득세를 낼 의무가 없다고 했다(s19·s20).
- 원인 (가)/(나): 규칙은 피상속인에게 소유권이 있었는지 묻지 않고, `Void`에 부동산실명법상 무효 등기가 없다. 조문의 상속 취득은 상속받는 물건을 전제로 한다(2016-12-27 판 제7조 제7항을 읽었다. **사건 당시 판은 확인 못 함**: 상속일을 판결에서 확인하지 않았다).
- **조건부**: 대장 전제만으로는 `Acquired`까지다(cause는 쟁점 -1의 finding과 같은 값). `Liable`은 `cause`(s19), 날짜 가정, "예외 사실 없음" 가정을 더해야 나온다. `contractVoid`(계약 무효 평가)를 참으로 두면 막힌다.
- **이미 알려짐**(ledger_gaps.txt "명의신탁 등기 무효와 상속").
- 고칠 방향: `.inheritance`에 피상속인 소유 요건(또는 `sellerNoTitle`류 예외)을 건다. 기댄 증명: 상속 갈래를 타는 것 2개(2005두9491-1, 2015두52296-1).

반대가 아니라고 본 것: 2003두13342-1의 `Acquired`/`Liable`은 법원이 제척기간 만료로 부과할 수 없다고 한 것이라 취득 자체와 모순되지 않는다(마). `¬ TrustorLiable`은 다른 과세대상의 부정(마).

#### 재현 R4

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.LocalTax.Acquisition.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R4.lean 으로 저장
lake env lean "$d/R4.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.LocalTax.Acquisition.Rules
set_option linter.unusedVariables false
namespace VJK.LocalTax.Acquisition

/-- 2015두52296-3: 대장 finding은 `subject` 하나다. `cause`는 원문 s19("소외인의 상속인")에서 더했다.
`date`는 판결에서 확인하지 못해 가정(1995. 1. 1. 이후)이고, 그 아래 가정들은 대장에 없는 예외 사실이
"없다"고 놓은 것이다. 법원: 명의신탁 보존등기가 무효라 상속인은 취득세를 낼 의무가 없다. -/
theorem c2015du52296_liable (w : World)
    (f1 : w.subject = .property) (cause : w.cause = .inheritance) (date : 19950101 ≤ w.date)
    (h1 : ¬ AlreadyAcquired w) (h2 : ¬ Void w) (h3 : ¬ w.timelyRescissionProven)
    (h4 : ¬ w.donationConditioned) (h5 : ¬ w.memberShare) : Liable w := by
  have hn : ¬ NonTaxed w := by
    intro h; simp [NonTaxed, cause] at h; exact Nat.not_lt.mpr date h
  have hu : ¬ Undone w := fun h => h3 h.2.2
  have ha : Acquired w := by simp [Acquired, cause]
  simp [Liable, f1, PropertyLiable, h1, ha, h2, hu, hn, h4, h5]

/-- 대장 전제만으로도 `Acquired`까지는 나온다(`cause`는 같은 판결 쟁점 -1의 finding f2와 같은 값). -/
theorem c2015du52296_acquired (w : World) (cause : w.cause = .inheritance) : Acquired w := by
  simp [Acquired, cause]

#print axioms c2015du52296_liable
#print axioms c2015du52296_acquired
end VJK.LocalTax.Acquisition
```

출력 원문:

```
'VJK.LocalTax.Acquisition.c2015du52296_liable' depends on axioms: [propext]
'VJK.LocalTax.Acquisition.c2015du52296_acquired' does not depend on any axioms
exit 0
```

## nts48 (VerifiedJudgeKr/NTS/Penalty/Rules.lean)

- 규칙 갈래 8개, 시험한 갈래 6개. 못 한 갈래: `JustCause`, `Excused` — 그 갈래가 읽는 `World` 필드를 전제로 가진 쟁점이 대장에 없다.
- 시험한 쟁점 40개(전제가 1개 이상). 전제가 없어 못 한 쟁점 19개.
- 양성 대조: 증명된 쟁점 0개 중 0개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 증명된 쟁점이 없는 영역이다. 폐세계 모델에서 2004두930-2에 `Upheld`, 93누15939-1·96누16308-3에 `Barred`가 서는데, 각각 `performanceUnexpectable`(판단) 또는 `reportedShort`(사실)가 대장에 없어서다(마).

## nts81 (VerifiedJudgeKr/NTS/Audit/Rules.lean)

- 규칙 갈래 24개, 시험한 갈래 23개. 못 한 갈래: `NoticeExcuse` — 그 갈래가 읽는 `World` 필드를 전제로 가진 쟁점이 대장에 없다.
- 시험한 쟁점 42개(전제가 1개 이상). 전제가 없어 못 한 쟁점 0개.
- 양성 대조: 증명된 쟁점 18개 중 8개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 단 이 영역은 양성 대조가 낮아 자동 탐색이 특히 약하다. 폐세계 모델의 2021두46742-1 `WaitDefect`(적극적 행위 사실 없음), 2021두46742-2 `CounterpartyDefect`(`liablePresumed` 사실 없음)는 미기록 사실 때문이다(마). 앞의 것은 ledger_gaps.txt 7번으로 **이미 알려짐**.

## ltx106 (VerifiedJudgeKr/LocalTax/PropertyClass/Rules.lean)

- 규칙 갈래 20개, 시험한 갈래 20개. 못 한 갈래 없음.
- 시험한 쟁점 23개(전제가 1개 이상). 전제가 없어 못 한 쟁점 4개.
- 양성 대조: 증명된 쟁점 15개 중 13개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 폐세계 모델에서만 `SepIndustrialWindow`(정의가 "취득일이 지났다는 사실이 없음"이라 사실이 비면 참), 2011두5551-1의 `SepHousing`(`maxUnitM2`·주택비율이 대장에 없음, no_facts로 **이미 알려짐**)이 선다(마). `SepDevSite`는 주석이 "긍정 결론에 쓰지 않는다"고 적은 넓은 갈래인데 대장 사건에서는 서지 않았다.

## prop107 (VerifiedJudgeKr/LocalTax/PropertyTaxpayer/Rules.lean)

- 규칙 갈래 10개, 시험한 갈래 10개. 못 한 갈래 없음.
- 시험한 쟁점 29개(전제가 1개 이상). 전제가 없어 못 한 쟁점 4개.
- 양성 대조: 증명된 쟁점 13개 중 7개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다(`ActualOwner` 생성자 탐색 포함).

## adm19 (VerifiedJudgeKr/Admin/TaxAction/Rules.lean)

- 규칙 갈래 13개, 시험한 갈래 13개. 못 한 갈래 없음.
- 시험한 쟁점 40개(전제가 1개 이상). 전제가 없어 못 한 쟁점 4개.
- 양성 대조: 증명된 쟁점 35개 중 34개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. `Barred`·`Reviewable` 등이 `inductive`라 생성자 탐색으로 시험했다. 폐세계 모델 탐색은 이 생성자를 만들지 못하므로 이 영역에는 효과가 없다. 나온 `¬ RemainderReviewable` 등은 다른 근거의 부정이고, 2018두57490의 `CancelledPartBarred`와 `NetIncreaseReviewable` 동시 성립은 처분의 서로 다른 부분이다(마).

## nts22 (VerifiedJudgeKr/NTS/Correction/Rules.lean)

- 규칙 갈래 34개, 시험한 갈래 34개. 못 한 갈래 없음.
- 시험한 쟁점 35개(전제가 1개 이상). 전제가 없어 못 한 쟁점 7개.
- 양성 대조: 증명된 쟁점 30개 중 26개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 2008두17134-2의 `MayRaiseOriginalDefects`와 `OriginalSuitMisdirected`, 2009두14439-1의 `NoticeIsDisposition`과 `NoticeDefectNotInherited`는 함께 서지만 서로 다른 물음이다(마). rules.json은 이 쌍을 적법·위법 양쪽 목표에 나눠 넣었으므로 목표 분류만으로는 반대로 보인다(라).

## nts15 (VerifiedJudgeKr/NTS/GoodFaith/Rules.lean)

- 규칙 갈래 10개, 시험한 갈래 10개. 못 한 갈래 없음.
- 시험한 쟁점 86개(전제가 1개 이상). 전제가 없어 못 한 쟁점 34개.
- 양성 대조: 증명된 쟁점 36개 중 35개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 2개 사건은 합친 전제가 모순이라(쟁점마다 다른 사실) 합친 시험에서 뺐다.

## nts47 (VerifiedJudgeKr/NTS/PenaltyKind/Rules.lean)

- 규칙 갈래 18개, 시험한 갈래 18개. 못 한 갈래 없음.
- 시험한 쟁점 57개(전제가 1개 이상). 전제가 없어 못 한 쟁점 13개.
- 양성 대조: 증명된 쟁점 30개 중 30개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다. 2017두65159-4의 `Imposable`은 무신고 사실이고 법원이 부정한 것은 부당한 방법의 높은 세율이다(마). 2016두35335-3의 `¬ HeavyLawful`, 2017두65159-2의 `¬ NoFilingAmount`는 다른 물음의 부정(마). 폐세계의 `MethodCorrect`는 정의가 "그 산식을 썼다는 사실이 없음"이라 당연히 선다(마).

## pit94 (VerifiedJudgeKr/PIT/CapitalAsset/Rules.lean)

- 규칙 갈래 18개, 시험한 갈래 18개. 못 한 갈래 없음.
- 시험한 쟁점 17개(전제가 1개 이상). 전제가 없어 못 한 쟁점 1개.
- 양성 대조: 증명된 쟁점 4개 중 4개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 1 (나)

**`Taxable`에 사업소득 예외가 걸려 있지 않다** (Rules.lean:215, 220) — 97누17674-1. 법원은 부동산매매업 소득이라 양도소득이 아니라고 했는데 대장 전제만으로 `Taxable`·`LandCharge`가 `BusinessExcluded`와 함께 선다.
- 원인 (나): 예외 술어는 있으나 결론 술어가 빼지 않는다. 1987-05-30 판 소득세법에서 제20조(사업소득)와 제23조(양도소득)가 별개 소득인 것을 확인했다. 겹칠 때 사업소득으로 본다는 것은 판례 법리다.
- **이미 알려짐**에 가깝다: ledger_gaps.txt가 "`¬ Taxable`도 성립하지 않는다"고 적었다.
- 고칠 방향: `Taxable := (…) ∧ ¬ BusinessExcluded w`. 기댄 증명: 목표가 `Taxable`인 것 1개(2011두23016-1), `LandCharge` 1개(2013두10519-1).

반대가 아니라고 본 것: 2011두18557-1의 `Taxable`은 법원이 국외자산을 전제로 한 처분을 위법이라 한 것이라 국내 주식 과세대상인 것과 모순되지 않는다(마).

#### 재현 R3

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.PIT.CapitalAsset.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R3.lean 으로 저장
lake env lean "$d/R3.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.PIT.CapitalAsset.Rules
set_option linter.unusedVariables false
namespace VJK.PIT.CapitalAsset

/-- 97누17674-1: 대장 findings f1~f3, assessment a1. 법원: 부동산매매업 소득이라 양도소득이 아니다. -/
theorem c97nu17674_taxable (w : World)
    (f1 : w.lawBefore = some 4803) (f2 : w.transferDate = some 19881224)
    (f3 : w.asset = some .land) (a1 : w.realEstateBusiness) :
    Taxable w ∧ LandCharge w ∧ BusinessExcluded w := by
  have h : LandCharge w := by simp [LandCharge, Since, f2, f3]
  exact ⟨Or.inl h, h, a1⟩

#print axioms c97nu17674_taxable
end VJK.PIT.CapitalAsset
```

출력 원문:

```
'VJK.PIT.CapitalAsset.c97nu17674_taxable' depends on axioms: [propext, Quot.sound]
exit 0
```

## pit101 (VerifiedJudgeKr/PIT/Unfair/Rules.lean)

- 규칙 갈래 16개, 시험한 갈래 16개. 못 한 갈래 없음.
- 시험한 쟁점 43개(전제가 1개 이상). 전제가 없어 못 한 쟁점 0개.
- 양성 대조: 증명된 쟁점 15개 중 14개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

시도한 방법으로는 안 나왔다.

- 법원이 처분을 유지한 2001두8452-2, 2013두18438-1에서 `¬ Denied`가 나온다. 증여 후 양도(`GiftDenied`)가 근거인 사건이라 제101조 제1항 갈래의 부정은 반대가 아니다(마). 반대로 증여가 아닌 사건에서는 `¬ GiftDenied`가 늘 나온다. rules.json의 "위법" 목표 `¬ Denied`, `¬ GiftDenied`는 근거 하나의 부정일 뿐이다(라).
- 86누863-1(법원: 산정 방법 위법)의 폐세계 `Denied`는 무상 제공 사실에서 나오고 법원이 판단한 것은 산정 방법이다(마).
- 갈래 겹침: `Denied`와 `Excepted`가 함께 설 수 있다(`Denied` Rules.lean:251, `Excepted` 258; R9, 사건 아님). 설계상 분리이며 rules_notes.md 25행에 **이미 알려짐**.
- **고치는 중** 85누134-1: `¬ GiftDenied`만 함께 나왔다(근거 하나의 부정).

#### 재현 R9

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.PIT.Unfair.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R9.lean 으로 저장
lake env lean "$d/R9.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.PIT.Unfair.Rules

namespace VJK.PIT.Unfair

def overlap : World :=
  { World.base with
    basis := .art41
    income := .business
    deal := .provide
    price := 0
    kin := some .child
    marketNotAsserted := true }

/-- 갈래 겹침(사건 아님): 친족에게 무상 제공했고 시가를 주장·입증하지 않았으면 `Denied`와 `Excepted`가 함께 선다. -/
theorem denied_and_excepted : Denied overlap ∧ Excepted overlap :=
  ⟨by simp [Denied, IncomeCovered, Related, IsKin, TypeMet, overlap, World.base],
   by simp [Excepted, overlap, World.base]⟩

#print axioms denied_and_excepted
end VJK.PIT.Unfair
```

출력 원문:

```
'VJK.PIT.Unfair.denied_and_excepted' depends on axioms: [propext, Quot.sound]
exit 0
```

## pit88 (VerifiedJudgeKr/PIT/Transfer/Rules.lean)

- 규칙 갈래 9개, 시험한 갈래 9개. 못 한 갈래 없음.
- 시험한 쟁점 73개(전제가 1개 이상). 전제가 없어 못 한 쟁점 14개.
- 양성 대조: 증명된 쟁점 59개 중 57개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 0

법원과 반대인 결론은 시도한 방법으로는 안 나왔다.

- 갈래 충돌(R7): `Transfer`(2011. 7. 21. 뒤 법리)와 `¬ TransferPre2011`(Rules.lean:210, 214)이 같은 사실에서 선다. 어느 쪽을 쓸지는 날짜 사실이 아니라 증명하는 쪽이 고른다. rules_notes.md 7행에 **이미 알려짐**. 2010두23644-1 전제에 가정형 `priceKept`를 더한 구성이다.
- 2014두44076-1, 92누17884-1 등 "양도 아님" 사건의 `TransferMet`은 적극 요건 하나일 뿐이다(마). 2010두23644-1의 `¬ TransferPre2011`은 옛 법리의 부정(마). 98두13492-1의 폐세계 `Transfer`는 다툼인 해제 사실이 대장에 없어서다(마).

#### 재현 R7

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.PIT.Transfer.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R7.lean 으로 저장
lake env lean "$d/R7.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.PIT.Transfer.Rules
set_option linter.unusedVariables false
namespace VJK.PIT.Transfer

/-- 2010두23644-1의 대장 전제(f1~f4, a1)에, 법원이 가정형(s18)으로만 말한 `priceKept`를 더했다.
같은 사실에서 새 법리(`Transfer`)는 양도, 옛 법리(`TransferPre2011`)는 양도 아님이다. -/
theorem pit88_two_eras (w : World)
    (f1 : w.asset = some .realEstate) (f2 : w.form = some .sale) (f3 : w.void = true)
    (f4 : w.registeredToBuyer = true) (a1 : w.permitEvasion) (kept : w.priceKept = true)
    (hu : ¬ Undone w) (ht : ¬ TrustDefeats w) : Transfer w ∧ ¬ TransferPre2011 w := by
  refine ⟨⟨?_, hu, ?_, ht⟩, ?_⟩
  · simp [TransferMet, InScope, Onerous, f1, f2]
  · intro h; exact h.2 ⟨a1, f4, kept⟩
  · intro h; simp [TransferPre2011, f3] at h

#print axioms pit88_two_eras
end VJK.PIT.Transfer
```

출력 원문:

```
'VJK.PIT.Transfer.pit88_two_eras' depends on axioms: [propext]
exit 0
```

## 다른 작업이 전제를 고치는 두 쟁점 (vat17 2013두6527-1, pit101 85누134-1) — 고치는 중

기준 커밋 f0cf5618의 대장 전제로 시험했고, **법원과 반대인 결론은 시도한 방법으로는 안 나왔다.** 반대 증명 11건에 넣지 않았다. 전제가 바뀌면 다시 시험해야 한다. 이 두 쟁점의 전제 수정은 이 작업의 범위가 아니다.

- vat17 2013두6527-1(법원: 공제): `Barred w`, `¬ Excused w`가 안 나왔다.
- pit101 85누134-1(법원: 적법): `¬ Denied w`, `Excepted w`, `ValuationDefective w`가 안 나왔다. `¬ GiftDenied w`는 나오지만 다른 근거의 부정이다.

#### 재현 R10

명령(레포 루트):

```sh
source "/Users/ranolp/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export PYTHONDONTWRITEBYTECODE=1
lake build VerifiedJudgeKr.VAT.InputTax.Rules VerifiedJudgeKr.PIT.Unfair.Rules
d=$(mktemp -d "$TMPDIR/vjk.XXXXXX")   # 아래 코드를 $d/R10.lean 으로 저장
lake env lean "$d/R10.lean"; echo "exit $?"
```

```lean
import VerifiedJudgeKr.VAT.InputTax.Rules
import VerifiedJudgeKr.PIT.Unfair.Rules

/-! 다른 작업이 전제를 고치는 두 쟁점. `fail_if_success`는 그 전술이 반대 목표를 증명하지 못해야 통과한다.
통과는 "이 방법으로는 안 나왔다"는 뜻이지 증명할 수 없다는 뜻이 아니다. -/
set_option linter.unusedVariables false

namespace VJK.VAT.InputTax

/-- 2013두6527-1(고치는 중). 대장 f1, a1. 법원: 공제. 반대 목표: `Barred`, `¬ Excused`. -/
example (w : World) (f1 : Item.supplier ∈ w.differs) (a1 : w.noFaultRecognized) : True := by
  fail_if_success
    have : Barred w := by
      simp [Barred, NoSupply, NoInvoice, WrongPeriod, FalseSupplier, FalseItem, NoVat, NoDeemedProof,
        PreRegistration, ExemptUse, StockLandCost, LandCost, OtherUsersExpense, ChainBar, f1, a1]; done
  fail_if_success
    have : ¬ Excused w := by
      simp [Excused, IssueSpecialExcused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed,
        NonOwnerLand, GoodFaithSupplier, f1, a1]; done
  trivial

/-- 대조: 같은 방식이 법원의 결론은 증명한다. -/
example (w : World) (f1 : Item.supplier ∈ w.differs) (a1 : w.noFaultRecognized) : Excused w := by
  simp [Excused, IssueSpecialExcused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed,
    NonOwnerLand, GoodFaithSupplier, f1, a1]

end VJK.VAT.InputTax

namespace VJK.PIT.Unfair

/-- 85누134-1(고치는 중). 대장 f1, f2, f4, a1, a2. 법원: 처분 적법. 반대 목표: `¬ Denied`, `Excepted`,
`ValuationDefective`. -/
example (w : World) (f1 : w.basis = .art55) (f2 : w.deal = .provide) (f4 : w.income = .realEstateRent)
    (a1 : w.relatedFound) (a2 : w.price = 0) : True := by
  fail_if_success
    have : ¬ Denied w := by
      simp [Denied, IncomeCovered, Related, TypeMet, f1, f2, f4, a1, a2]; done
  fail_if_success
    have : Excepted w := by simp [Excepted]; done
  fail_if_success
    have : ValuationDefective w := by simp [ValuationDefective]; done
  trivial

/-- 대조: 같은 방식이 법원의 결론은 증명한다. -/
example (w : World) (f1 : w.basis = .art55) (f2 : w.deal = .provide) (f4 : w.income = .realEstateRent)
    (a1 : w.relatedFound) (a2 : w.price = 0) : Denied w := by
  simp [Denied, IncomeCovered, Related, TypeMet, f1, f2, f4, a1, a2]

/-- 반대 방향 목표 가운데 `¬ GiftDenied`는 나온다. 증여 후 양도가 아닌 사건이라 다른 근거의 부정이고,
법원의 처분 적법(`Denied`)과 반대가 아니다. -/
theorem c85nu134_not_gift (w : World) (f2 : w.deal = .provide) : ¬ GiftDenied w := by
  intro h; simp [GiftDenied, f2] at h

#print axioms c85nu134_not_gift
end VJK.PIT.Unfair
```

출력 원문:

```
'VJK.PIT.Unfair.c85nu134_not_gift' depends on axioms: [propext]
exit 0
```
