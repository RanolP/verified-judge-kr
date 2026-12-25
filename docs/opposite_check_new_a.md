# 반대 결론 시험 (19개 영역, 기준 커밋 f0cf5618)

영역별 결과. 요약·방법은 모든 영역을 적은 뒤 앞에 붙인다.

## vat17 (VerifiedJudgeKr/VAT/InputTax/Rules.lean)

- 규칙 갈래 21개, 시험한 갈래 20개. 못 한 갈래: `NoDeemedProof` — 그 갈래가 읽는 `World` 필드를 전제로 가진 쟁점이 대장에 없다.
- 시험한 쟁점 53개(전제가 1개 이상). 전제가 없어 못 한 쟁점 23개.
- 양성 대조: 증명된 쟁점 19개 중 18개의 법원 결론을 같은 자동 탐색이 다시 증명했다.
- 반대 증명: 2 (마 1, 라 1)

대장 전제만으로 법원(공제)과 반대인 `Barred`가 나온 쟁점 2개. 둘 다 이미 알려진 것이다.

- **2000두8097-1** — `WrongPeriod`(Rules.lean:80, 과세기간 경과 후 교부). (마) 법원이 따른 85누398 법리를 2002두5771 전원합의체가 바꿨고 규칙은 바뀐 법리를 따른다. ledger_gaps.txt `rule_conflict`로 **이미 알려짐**. 고칠 방향: 사람이 정할 것(사건 당시 판례를 따를지).
- **2001두8964-1** — `FalseItem`(Rules.lean:96). (라) `Barred`는 단서를 보지 않는다(rules_notes.md, **이미 알려짐**). 판결 s9는 시행령 제60조 제2항 제2호(착오 기재 + 거래 확인)를 적용해 공제했다. 원문(2000-12-29 판 시행령)으로 제2호가 착오를 요건으로 함을 확인했다. 대장에는 `byMistake`가 없다. 종전 운영자 명의를 사정 때문에 적은 것이 "착오"인지는 사람이 정할 것이다(긍정: 법원이 제2호를 적용함. 부정: 판결이 든 경위는 알고 적은 것처럼 읽힘). 고칠 방향: 불공제 목표를 `Barred w ∧ ¬ Excused w` 꼴로.
- 갈래 충돌(R5의 `barred_and_excused`): `WrongPeriod`의 셋째 선언지(작성일자의 과세기간 ≠ 공급 과세기간)와 `SamePeriodConfirmed`가 같은 사실에서 함께 선다(`SamePeriodConfirmed`, Rules.lean:156).
- 기댄 증명: 목표가 `Barred w`인 증명 15개(그중 `WrongPeriod`를 쓴 것 4개). `FalseItem`만 쓴 증명은 이름 검색으로 0개.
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
