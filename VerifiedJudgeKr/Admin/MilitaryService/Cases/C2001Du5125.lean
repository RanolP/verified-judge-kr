import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2002-06-25 선고 2001두5125 (병역처분취소처분및신체검사통지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-06-25_2001두5125.md` (sha256 `ba56eabc4a351370…`).
문장 대장: `docs/mil88/ledger/2001두5125.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2001Du5125

namespace I1

/-!
## 쟁점 2001두5125-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s9] 원문: "피고의 이 사건 처분은 적법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: law_at_removal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1967. 5. 12.생으로서" -/
  f1 : w.birthOn = some 19670512
  /-- [s9] 원문: "의사 자격을 취득하지 못하였다는 이유로 위 병적에서 제적된 사실" -/
  f2 : w.extKind = some .cadetRemoved
  /-- [s9] 원문: "1995. 8. 23. 의사 자격을 취득하지 못하였다는 이유로 위 병적에서 제적된" -/
  f3 : w.extensionYear = some 1995
  /-- [s9] 원문: "1999. 5. 27. 14:00에 서울지방병무청 제2징병검사장에서 신체검사를 받을 것을 통지한 사실" -/
  f4 : w.asOf = some 19990527
  /-- [s9] 원문: "신체검사를 받을 것을 통지한 사실" -/
  f5 : w.service = some .exam

theorem holding (w : World) (hf : Findings w) : exemptAge w = some 36 ∧ ¬ AgeExempt w := by
  constructor
  · simp [exemptAge, extended, hf.f1, hf.f2, hf.f3, exemptAges, Date.year]
  · simp [AgeExempt, extended, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, exemptAges, Date.year]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    birthOn := some 19670512
    extKind := some .cadetRemoved
    extensionYear := some 1995
    asOf := some 19990527
    service := some .exam }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2001Du5125
