import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2007-03-29 선고 2005도7032 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2007-03-29_2005도7032.md` (sha256 `573132432ea67620…`).
문장 대장: `docs/mil88/ledger/2005도7032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2005Do7032

namespace I1

/-!
## 쟁점 2005도7032-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s10] 원문: "무죄를 선고한 제1심판결을 그대로 유지한 것은, 공익근무요원의 구 병역법 제89조의2 제1호 위반죄의 성부 및 공소시효의 기산점 등에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: one_crime
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2001. 1. 2.부터 같은 달 6.까지(5일간), 같은 달 8. 및 같은 달 9.(2일간), 같은 달 18.(1일간), 같은 해 6. 9.(1일간) 및 같은 달 13.(1일간) 각 복무이탈행위를 한 후 해당 복무기관의 장에 의해 2001. 6. 13. 같은 해 1. 2.부터 같은 달 18.까지 통산 8일간 복무이탈행위를 하였음을 이유로 수사기관에 고발되어 검사의 기소유예처분을 받은 사실, 그 후 피고인이 근무에 복귀한 다음 다시 정당한 사유 없이 2001. 11. 12.(1일간), 같은 달 14.(1일간), 같은 해 12. 5.(1일간), 같은 달 12.(1일간), 같은 달 27.(1일간), 같은 달 31.(1일간), 2002. 1. 4.(1일간), 2004. 10. 25.(1일간) 통산 8일간의 복무이탈행위를 한 사실" -/
  f1 : w.absences = some [(20010102, 5), (20010108, 2), (20010118, 1), (20010609, 1), (20010613, 1), (20011112, 1), (20011114, 1), (20011205, 1), (20011212, 1), (20011227, 1), (20011231, 1), (20020104, 1), (20041025, 1)]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priorFinalOn = none
  /-- [s9] 원문: "최종의 복무이탈행위가 행해진 2004. 10. 25.부터 진행한다" -/
  f3 : w.lastAbsentOn = some 20041025
  /-- [s8] 원문: "검사가 2005. 2. 14.에 2001. 11. 12.부터 2004. 10. 25.까지 통산 8일간의 위 복무이탈행위에 대하여 이 사건 공소를 제기한 사실" -/
  f4 : w.indictedOn = some 20050214

theorem holding (w : World) (hf : Findings w) : EightDays w ∧ ¬ TimeBarred w := by
  constructor
  · simp [EightDays, hf.f1, hf.f2, totalDays]
  · simp [TimeBarred, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absences := some [(20010102, 5), (20010108, 2), (20010118, 1), (20010609, 1), (20010613, 1), (20011112, 1), (20011114, 1), (20011205, 1), (20011212, 1), (20011227, 1), (20011231, 1), (20020104, 1), (20041025, 1)]
    priorFinalOn := none
    lastAbsentOn := some 20041025
    indictedOn := some 20050214 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2005Do7032
