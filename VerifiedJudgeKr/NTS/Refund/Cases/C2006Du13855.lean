import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2008-04-24 선고 2006두13855 (부가가치세경정청구기각처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-04-24_2006두13855.md` (sha256 `660bb3b087c657d0…`).
문장 대장: `docs/nts45/ledger/2006두13855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2006Du13855

namespace I1

/-!
## 쟁점 2006두13855-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s15] 원문: "원심의 위와 같은 판단은 옳고, 거기에 상고이유의 주장과 같은 후발적 경정청구 사유에 관한 법리오해 등의 위법이 있다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "회사정리계획인가의 결정 지연으로 인하여 정리채권의 대손 확정 여부가 지체되었다는 사유" -/
  f1 : w.event = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "회사정리계획인가의 결정 지연으로 인하여 정리채권의 대손 확정 여부가 지체되었다는 사유는 구 국세기본법(2007. 12. 31. 법률 제8830호로 개정되기 전의 것) 제45조의2 제2항 소정의 후발적 경정청구 사유에 해당하지 않는다고 판단하였는바, 관계 법령에 비추어 살펴보면, 원심의 위와 같은 판단은 옳고" -/
  a1 : ¬ w.similar

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ SubsequentOk w := by
  apply not_subsequent_of_not_ground
  intro hg
  simp only [Ground, hf.f1] at hg
  exact ha.a1 hg.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2006Du13855
