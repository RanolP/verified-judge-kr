import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1999-06-25 선고 98도3138 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1999-06-25_98도3138.md` (sha256 `3c2474ea7cca97c1…`).
문장 대장: `docs/mil88/ledger/98도3138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C98Do3138

namespace I1

/-!
## 쟁점 98도3138-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s11] 원문: "위와 같은 사정을 가지고 정당한 사유가 있었다고 볼 수도 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "군장학생선발사퇴거부처분을 취소하여 달라는 행정소송을 제기하여 소송이 계속중에 있었다" -/
  f1 : w.reason = some .litigation
  /-- [s11] 원문: "입교지정일 이전인 1997. 4. 2. 이미 기각되었으므로" -/
  f2 : w.stayGranted = some false

theorem holding (w : World) (hf : Findings w) : NotCause w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .litigation
    stayGranted := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C98Do3138
