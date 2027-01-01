import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1993-04-27 선고 92누11220 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-27_92누11220.md` (sha256 `731c0b11c23e3970…`).
문장 대장: `docs/pit88/ledger/92누11220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C92Nu11220

namespace I1

/-!
## 쟁점 92누11220-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "원심의 이러한 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: basis_security
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "차용금채무 금 900,000원의 담보조로 위 소외인 앞으로 소유권이전등기를 경료" -/
  f1 : w.form = some .securityTitle

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w ∧ BasisFromFirst w := by
  have h0 : ¬ Onerous w := by simp [Onerous, hf.f1]
  exact ⟨fun h => h0 h.1.2, Or.inr (Or.inr hf.f1), h0⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityTitle }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C92Nu11220
