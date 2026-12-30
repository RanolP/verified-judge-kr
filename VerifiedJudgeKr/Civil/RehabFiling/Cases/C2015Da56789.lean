import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2018-07-24 선고 2015다56789 (회생채권조사확정재판에대한이의의소)

원문: precedent-kr `민사/대법원/대법원_2018-07-24_2015다56789.md` (sha256 `34d855610abeab49…`).
문장 대장: `docs/rehab152/ledger/2015다56789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2015Da56789

namespace I1

/-!
## 쟁점 2015다56789-1 — 보정용

법원의 결론: 추후 보완신고를 받아들여야 한다
[s23] 원문: "이 사건 채권조사확정재판에 대한 이의의 소에서 위 추완신고의 적법 여부를 다툴 수 없다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: late_examined
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "회생법원이 피고의 추완신고에 대하여 추완신고의 요건을 갖춘 것으로 인정하고 특별조사기일을 연" -/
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

end VJK.Civil.RehabFiling.Cases.C2015Da56789
