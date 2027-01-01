import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1998-07-24 선고 97누20335 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-24_97누20335.md` (sha256 `ade66e96430408de…`).
문장 대장: `docs/inh13/ledger/97누20335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C97Nu20335

namespace I1

/-!
## 쟁점 97누20335-1 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s10] 원문: "그 사용 용도가 객관적으로 명백하다고 판단한 조처는 기록과 관계 증거에 비추어 보면, 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: usage_debt_repaid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제4조 제1항(현행 상속세및증여세법 제13조 제1항, 제14조 제1항 참조) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 4662
  /-- [s10] 원문: "위 예금인출금 148,000,000원" -/
  f2 : w.source = .withdrawal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 예금인출금 148,000,000원 전부가 소외 2에 대한 차용금 채무의 변제에 사용되었음을 인정하여" -/
  a1 : w.spent = .debtRepaid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Presumed w := by
  exact not_presumed_of_clear w (by simp [UsageUnclear, ha.a1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662
    source := .withdrawal
    spent := .debtRepaid }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누20335-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "위 증거들만으로 위 예금인출금이 위 대출원리금의 변제에 사용되었다고 단정하기는 어렵다 할 것이다"

**미증명** (court_undetermined): 1993. 1. 4.자 예금인출금 가운데 304,137,423원이 대출원리금 변제에 쓰였다는 원심 인정을 심리미진·채증법칙 위반으로 파기환송했다. 대법원은 용도가 명백한지(usageUnclear)의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제4조 제1항(현행 상속세및증여세법 제13조 제1항, 제14조 제1항 참조) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 4662
  /-- [s13] 원문: "예금인출금 318,644,617원" -/
  f2 : w.source = .withdrawal

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662
    source := .withdrawal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 97누20335-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "위 임대보증금 중 사용 용도가 객관적으로 명백한 것이 그 전액이라고는 단정할 수 없다 할 것이다"

**미증명** (court_undetermined): 임대보증금 770,620,680원 전액의 용도가 명백하다는 원심 판단을 심리미진으로 파기환송했다. 대법원은 용도가 명백한 금액이 얼마인지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제4조 제1항(현행 상속세및증여세법 제13조 제1항, 제14조 제1항 참조) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 4662
  /-- [s9] 원문: "이 사건 임대건물의 임대보증금반환 채무의 부담으로 조달한 위 금 1,510,000,000원" -/
  f2 : w.source = .borrowing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662
    source := .borrowing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.EstateBase.Cases.C97Nu20335
