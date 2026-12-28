import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-04-25 선고 95다4056 (임금)

원문: precedent-kr `민사/대법원/대법원_1997-04-25_95다4056.md` (sha256 `a2be696bb02e12b0…`).
문장 대장: `docs/cba32/ledger/95다4056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C95Da4056

namespace I1

/-!
## 쟁점 95다4056-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 비조합원에게 적용되지 않는다
[s34] 원문: "위 원고들은 노동조합법 제37조에 의하여 위 각 단체협약의 적용을 받게 되는 동종의 근로자라고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: same_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "조합원 자격이 없을 뿐만 아니라" -/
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

end VJK.Labor.CollectiveAgreement.Cases.C95Da4056
