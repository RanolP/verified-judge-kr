import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 수원지방법원 2010-07-01 선고 2010노1832 (병역법위반)

원문: precedent-kr `형사/하급심/수원지방법원_2010-07-01_2010노1832.md` (sha256 `3f66974d306ae9b3…`).
문장 대장: `docs/mil88/ledger/2010노1832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2010No1832

namespace I1

/-!
## 쟁점 2010노1832-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s35] 원문: "범죄로 되지 아니하는 경우에 해당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "2009. 9. 17.부터 2009. 9. 21.까지 3일간, 2009. 9. 23.부터 2009. 9. 24.까지 2일간 등 통산 5일간의 복무이탈 범행(2009. 1. 13.부터 2009. 1. 15.까지 3일간의 복무이탈 범행을 제외한 나머지 부분)만으로는" -/
  f1 : w.absences = some [(20090917, 20090921, 3), (20090923, 20090924, 2), (20090113, 20090115, 3)]
  /-- [s24] 원문: "그 판결이 2009. 5. 16. 확정된 사실" -/
  f2 : w.priorFinalOn = some 20090516
  /-- [s24] 원문: "피고인은 2009. 5. 8. 수원지방법원 안산지원에서 ‘2008. 12. 9.경부터 2008. 12. 12.경까지 4일간, 2008. 12. 15.경부터 2008. 12. 18.경까지 4일간 등 통산 8일간의 기간 동안 정당한 사유 없이 공익근무요원으로서 복무를 이탈하였다’는 내용의 병역법위반죄로 징역 6월, 집행유예 2년의 판결을 선고받아" -/
  f3 : w.priorRuledOn = some 20090508

theorem holding (w : World) (hf : Findings w) : ¬ Absence w := by
  intro h
  have h8 := h.1
  simp [EightDays, hf.f1, hf.f2, hf.f3, totalDays] at h8

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absences := some [(20090917, 20090921, 3), (20090923, 20090924, 2), (20090113, 20090115, 3)]
    priorFinalOn := some 20090516
    priorRuledOn := some 20090508 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010노1832-2 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s40] 원문: "확정판결이 있는 경우에 해당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "2009. 1. 13.부터 2009. 1. 15.까지 3일간 복무이탈하였다는 부분은" -/
  f1 : w.absences = some [(20090113, 20090115, 3)]
  /-- [s24] 원문: "피고인은 2009. 5. 8. 수원지방법원 안산지원에서 ‘2008. 12. 9.경부터 2008. 12. 12.경까지 4일간, 2008. 12. 15.경부터 2008. 12. 18.경까지 4일간 등 통산 8일간의 기간 동안 정당한 사유 없이 공익근무요원으로서 복무를 이탈하였다’는 내용의 병역법위반죄로 징역 6월, 집행유예 2년의 판결을 선고받아" -/
  f2 : w.priorRuledOn = some 20090508
  /-- [s24] 원문: "그 판결이 2009. 5. 16. 확정된 사실" -/
  f3 : w.priorFinalOn = some 20090516

theorem holding (w : World) (hf : Findings w) : CoveredByFinal w := by
  refine ⟨[(20090113, 20090115, 3)], 20090508, 20090516, hf.f1, by simp, hf.f2, hf.f3, by decide, ?_⟩
  intro p hp
  simp at hp
  subst hp
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absences := some [(20090113, 20090115, 3)]
    priorRuledOn := some 20090508
    priorFinalOn := some 20090516 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MilitaryService.Cases.C2010No1832
