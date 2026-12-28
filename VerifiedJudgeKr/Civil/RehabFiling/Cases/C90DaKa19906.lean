import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1990-10-23 선고 90다카19906 (정리채권확정)

원문: precedent-kr `민사/대법원/대법원_1990-10-23_90다카19906.md` (sha256 `f43e00dbeae9727c…`).
문장 대장: `docs/rehab152/ledger/90다카19906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C90DaKa19906

namespace I1

/-!
## 쟁점 90다카19906-1 — 보정용

법원의 결론: 추후 보완신고를 받아들여야 한다
[s7] 원문: "이 사건 정리채권확정의 소에서 새삼스럽게 위 추완신고의 적법여부를 다툴 수 없는 것이라고 판시하고 있는 바, 기록에 의하여 살펴보면 원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: late_examined
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "정리법원이 원고의 정리채권추완신고에 대하여 그 추완신고요건을 갖춘 것으로 인정하고 특별조사기일을 연" -/
  f1 : w.speciallyExamined = some true

theorem holding (w : World) (hf : Findings w) : SupplementOK w := by
  exact Or.inl (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    speciallyExamined := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C90DaKa19906
