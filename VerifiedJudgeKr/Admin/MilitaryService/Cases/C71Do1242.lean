import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1971-12-28 선고 71도1242 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1971-12-28_71도1242.md` (sha256 `7e60e98c4ebb61d8…`).
문장 대장: `docs/mil88/ledger/71도1242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C71Do1242

namespace I1

/-!
## 쟁점 71도1242-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s6] 원문: "정당한 사유가 있는 경우에 해당된다고는 볼수 없다하여 병역법위반 법행사실을 인정 하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: day_pain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "소정 응소기일 새벽에 복통이 일어나 피고인 집에서 약물치료를 받은 사실" -/
  f1 : w.illness = some .dayPain
  /-- [s6] 원문: "관계당국에 응소 불능 신고서, 또는 응소기일 연기원서를 제출한 바도 없는" -/
  f2 : w.illnessReported = some false

theorem holding (w : World) (hf : Findings w) : NotCause w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    illness := some .dayPain
    illnessReported := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C71Do1242
