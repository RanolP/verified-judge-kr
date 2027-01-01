import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2005-05-12 선고 2003다52456 (임금)

원문: precedent-kr `민사/대법원/대법원_2005-05-12_2003다52456.md` (sha256 `bfe68ae6c6a66b37…`).
문장 대장: `docs/cba32/ledger/2003다52456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2003Da52456

namespace I1

/-!
## 쟁점 2003다52456-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s9] 원문: "노동조합원이 아닌 원고들에게 위 단체협약 변경의 효력이 미치지 아니한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: covered_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "노동조합에 가입한 근로자의 수가 노동조합에 가입할 수 있는 총 근로자의 반수에 이르지 못하였던" -/
  f1 : w.halfFound = some false
  /-- [s9] 원문: "노동조합원이 아닌 원고들에게" -/
  f2 : w.joined = some false

theorem holding (w : World) (hf : Findings w) : NotBound w := by
  exact Or.inr ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    halfFound := some false
    joined := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2003Da52456
