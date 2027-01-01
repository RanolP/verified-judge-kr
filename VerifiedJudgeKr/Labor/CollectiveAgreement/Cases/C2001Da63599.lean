import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2004-02-12 선고 2001다63599 (임금)

원문: precedent-kr `민사/대법원/대법원_2004-02-12_2001다63599.md` (sha256 `3c868950902ac7e4…`).
문장 대장: `docs/cba32/ledger/2001다63599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Da63599

namespace I1

/-!
## 쟁점 2001다63599-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s12] 원문: "피고 회사의 단체협약의 일반적 구속력이 미치는 동종의 근로자라고 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: same_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "단체협약 제5조 제1호에서 일반직 사원은 조합원의 범위에서 제외하도록 규정되어 있고" -/
  f1 : w.excluded = some .generalStaff
  /-- [s12] 원문: "일반직 사원인 위 23 내지 37 원고들" -/
  f2 : w.workers = some [.generalStaff]

theorem holding (w : World) (hf : Findings w) : NotExtended w := by
  exact Or.inr (Or.inr ⟨_, _, hf.f1, hf.f2, by simp, by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    excluded := some .generalStaff
    workers := some [.generalStaff] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2001Da63599
