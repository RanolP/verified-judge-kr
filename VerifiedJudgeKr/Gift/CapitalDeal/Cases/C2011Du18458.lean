import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2013-11-14 선고 2011두18458 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-14_2011두18458.md` (sha256 `858e017ba121d53f…`).
문장 대장: `docs/gift38/ledger/2011두18458.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2011Du18458

namespace I1

/-!
## 쟁점 2011두18458-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s11] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍"

이 판결이 스스로 세운 법리로 증명함: service_market_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "상증세법 제41조의4 제1항 제2호를 유추적용하여" -/
  f1 : w.valuedByLoanAnalogy = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "일종의 용역 제공으로 인한 이익의 증여" -/
  a1 : w.basis = some .useService

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  have := h.serviceValuation ha.a1
  rw [hf.f1] at this
  exact Bool.noConfusion this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .useService
    valuedByLoanAnalogy := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2011Du18458
