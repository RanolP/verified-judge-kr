import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2004-01-29 선고 2001다5142 (출입금지)

원문: precedent-kr `민사/대법원/대법원_2004-01-29_2001다5142.md` (sha256 `8d3b6a2f65916ff5…`).
문장 대장: `docs/cba32/ledger/2001다5142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Da5142

namespace I1

/-!
## 쟁점 2001다5142-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s12] 원문: "위 단체협약의 적용을 받을 수 없고, 위 단체협약의 적용이 예상된다고 할 수도 없어 법 제35조의 규정에 따라 단체협약의 적용을 받게 되는 '동종의 근로자'에 해당한다고 볼 수도 없다"

이 판결이 스스로 세운 법리로 증명함: same_kind, scope_exclusion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "과장급 이상의 직책을 가진 자는 조합원이 될 수 없다고 규정되어 있고" -/
  f1 : w.excluded = some .manager
  /-- [s12] 원문: "피고가 1996. 1. 1. 이후 이 사건 징계처분에 이르기까지 원고 회사의 과장으로 근무하여 왔으면서도" -/
  f2 : w.workers = some [.manager]
  /-- [s12] 원문: "피고가 1998. 4. 23. 원고 회사 노동조합에 가입한 사실" -/
  f3 : w.joined = some true

theorem holding (w : World) (hf : Findings w) : NotBound w := by
  exact Or.inl (Or.inr ⟨_, _, hf.f1, hf.f2, by simp, by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    excluded := some .manager
    workers := some [.manager]
    joined := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2001Da5142
