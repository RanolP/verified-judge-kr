import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1990-03-13 선고 89도2399 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1990-03-13_89도2399.md` (sha256 `b8f72ff704cd24ba…`).
문장 대장: `docs/mil88/ledger/89도2399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C89Do2399

namespace I1

/-!
## 쟁점 89도2399-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s12] 원문: "입영기피에 관한 정당한 사유에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: litigation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 해고의 무효확인소송을 제기하였고" -/
  f1 : w.reason = some .litigation
  /-- [s13] 원문: "입영통지처분효력가처분신청을 했으나 역시 기각되었음" -/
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

end VJK.Admin.MilitaryService.Cases.C89Do2399
