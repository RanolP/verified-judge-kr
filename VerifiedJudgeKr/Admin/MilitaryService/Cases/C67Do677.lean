import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1967-06-13 선고 67도677 (병역법 위반)

원문: precedent-kr `형사/대법원/대법원_1967-06-13_67도677.md` (sha256 `47598731549a22fc…`).
문장 대장: `docs/mil88/ledger/67도677.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C67Do677

namespace I1

/-!
## 쟁점 67도677-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s12] 원문: "정당한 사유가 된다고 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: illness
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고인은 치핵, 내라는 병으로 1966.1.4부터 약1주일의 안정가료를 요한다고 되어 있다" -/
  f1 : w.illness = some .needsRest
  /-- [s10] 원문: "1966.1.5 진단서를 첨부하여 입영불능신고서를 포천군 이동면에 제출하였던 사실이 인정된다" -/
  f2 : w.illnessReported = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.postponeDenied = none

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inl ⟨Or.inl hf.f1, hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    illness := some .needsRest
    illnessReported := some true
    postponeDenied := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C67Do677
