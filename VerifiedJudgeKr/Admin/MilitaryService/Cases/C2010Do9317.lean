import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2011-03-10 선고 2010도9317 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2011-03-10_2010도9317.md` (sha256 `fee0e4cd42c733c2…`).
문장 대장: `docs/mil88/ledger/2010도9317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2010Do9317

namespace I1

/-!
## 쟁점 2010도9317-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s12] 원문: "형사소송법 제325조 전단에 의하여 무죄를 선고하여야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: split_final
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2009. 1. 13.부터 2009. 1. 15.까지 3일간의 복무이탈 범행은 확정판결이 있는 때에 해당하여 형사소송법 제326조 제1호에 의하여 면소를 선고하여야 할 것이고, 이 사건 공소사실 중 2009. 9. 17.부터 2009. 9. 21.까지 3일간, 2009. 9. 23.부터 2009. 9. 24.까지 2일간 등 통산 5일간의 복무이탈 범행" -/
  f1 : w.absences = some [(20090113, 20090115, 3), (20090917, 20090921, 3), (20090923, 20090924, 2)]
  /-- [s10] 원문: "그 판결이 2009. 5. 16. 확정된 사실" -/
  f2 : w.priorFinalOn = some 20090516
  /-- [s10] 원문: "피고인은 2009. 5. 8. 수원지방법원 안산지원에서 ‘2008. 12. 9.경부터 2008. 12. 12.경까지 4일간, 2008. 12. 15.경부터 2008. 12. 18.경까지 4일간 등 통산 8일간의 기간 동안 정당한 사유 없이 공익근무요원으로서 복무를 이탈하였다’는 내용의 구 병역법 위반죄로 징역 6월에 집행유예 2년의 판결을 선고받아" -/
  f3 : w.priorRuledOn = some 20090508

theorem holding (w : World) (hf : Findings w) : ¬ Absence w := by
  intro h
  have h8 := h.1
  simp [EightDays, hf.f1, hf.f2, hf.f3, totalDays] at h8

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absences := some [(20090113, 20090115, 3), (20090917, 20090921, 3), (20090923, 20090924, 2)]
    priorFinalOn := some 20090516
    priorRuledOn := some 20090508 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도9317-2 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s12] 원문: "형사소송법 제326조 제1호에 의하여 면소를 선고하여야 할 것이고"

이 판결이 스스로 세운 법리로 증명함: covered_final
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2009. 1. 13.부터 2009. 1. 15.까지 3일간의 복무이탈 범행" -/
  f1 : w.absences = some [(20090113, 20090115, 3)]
  /-- [s10] 원문: "피고인은 2009. 5. 8. 수원지방법원 안산지원에서 ‘2008. 12. 9.경부터 2008. 12. 12.경까지 4일간, 2008. 12. 15.경부터 2008. 12. 18.경까지 4일간 등 통산 8일간의 기간 동안 정당한 사유 없이 공익근무요원으로서 복무를 이탈하였다’는 내용의 구 병역법 위반죄로 징역 6월에 집행유예 2년의 판결을 선고받아" -/
  f2 : w.priorRuledOn = some 20090508
  /-- [s10] 원문: "그 판결이 2009. 5. 16. 확정된 사실" -/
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

end VJK.Admin.MilitaryService.Cases.C2010Do9317
