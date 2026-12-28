import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2004-01-29 선고 2001다6800 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_2004-01-29_2001다6800.md` (sha256 `5d0812b8451b6411…`).
문장 대장: `docs/cba32/ledger/2001다6800.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Da6800

namespace I1

/-!
## 쟁점 2001다6800-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 비조합원에게 적용되지 않는다
[s18] 원문: "위 노동조합에 조합원으로 가입하였다 하더라도 위 단체협약의 적용을 받을 수는 없다고 판시한 제1심판결의 결론을 유지한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: same_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고 회사의 과장으로 근무해 온 원고는 피고 회사의 단체협약 제5조 제1항 제1호에 의하여 조합원으로서의 자격이 인정되지 않는 '과장급 이상의 직책을 가진 자'로서" -/
  f1 : w.eligible = some false

theorem holding (w : World) (hf : Findings w) : NotExtended w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eligible := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2001Da6800
