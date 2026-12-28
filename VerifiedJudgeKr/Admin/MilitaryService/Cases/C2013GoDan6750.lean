import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 인천지방법원 2013-11-14 선고 2013고단6750 (병역법위반)

원문: precedent-kr `형사/하급심/인천지방법원_2013-11-14_2013고단6750.md` (sha256 `cf738ff9b831679e…`).
문장 대장: `docs/mil88/ledger/2013고단6750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2013GoDan6750

namespace I1

/-!
## 쟁점 2013고단6750-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s10] 원문: "정당한 이유 없이 ○○○○고등학교에 출근하지 아니하여 통산 13일간 복무를 이탈하였다"

**미증명** (no_facts): 확정판결 뒤 13일의 이탈은 증명된다. 공소제기일과 정당한 사유에 관한 사정이 판결문에 없어 죄의 성립까지는 증명하지 않았다. 이 사건의 유죄는 대법원 2014도5132에서 정당한 사유를 이유로 파기되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2013. 7. 19.부터 같은 달 24.까지 4일간(토·일요일 제외), 2013. 7. 29.부터 같은 달 30.까지 2일간, 2013. 8. 1.부터 같은 달 2.까지 2일간, 2013. 8. 7.부터 같은 달 12.까지 4일간(토·일요일 제외), 2013. 8. 14. 1일간" -/
  f1 : w.absences = some [(20130719, 20130724, 4), (20130729, 20130730, 2), (20130801, 20130802, 2), (20130807, 20130812, 4), (20130814, 20130814, 1)]
  /-- [s7] 원문: "같은 달 13. 위 판결이 확정되어" -/
  f2 : w.priorFinalOn = some 20130713

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EightDays w := by
  simp [EightDays, hf.f1, hf.f2, totalDays]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absences := some [(20130719, 20130724, 4), (20130729, 20130730, 2), (20130801, 20130802, 2), (20130807, 20130812, 4), (20130814, 20130814, 1)]
    priorFinalOn := some 20130713 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2013GoDan6750
