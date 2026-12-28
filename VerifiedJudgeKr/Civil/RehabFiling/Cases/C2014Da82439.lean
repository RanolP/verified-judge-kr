import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2016-11-25 선고 2014다82439 (구상금)

원문: precedent-kr `민사/대법원/대법원_2016-11-25_2014다82439.md` (sha256 `4529b585e79fca33…`).
문장 대장: `docs/rehab152/ledger/2014다82439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2014Da82439

namespace I1

/-!
## 쟁점 2014다82439-1 — 보정용

법원의 결론: 회생채권(정리채권)이다
[s26] 원문: "원고의 삼능건설에 대한 위 구상금채권은 회생채권에 해당한다고 볼 사유가 있다"

이 판결이 스스로 세운 법리로 증명함: joint_tort_reimburse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "삼능건설에 대하여 2009. 5. 6. 회생절차가 개시되었고" -/
  f1 : w.act = .drba ∧ w.commence = some 20090506
  /-- [s22] 원문: "원고와 피고들의 이 사건 하자 발생 관련 공동불법행위책임이 인정되자, 원고가 2013. 8. 20. 원고 소유 재산에 대한 강제집행을 막기 위하여 판결원리금 중 1,399,164,083원을 관리공사에 변제한 사실" -/
  f2 : w.cause = some .jointTort
  /-- [s22] 원문: "피고 대제와 삼능건설이 공동으로 시공을 맡아 2004. 8. 30. 완공된 사실" -/
  f3 : ∃ d, w.causeOn = some d ∧ d ≤ 20040830

theorem holding (w : World) (hf : Findings w) : Rehab118 w := by
  obtain ⟨d, hd, hle⟩ := hf.f3
  refine ⟨?_, by simp [hf.f2]⟩
  simp only [CauseBefore, hd, hf.f1.2]
  exact Or.inl (Nat.lt_of_le_of_lt hle (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20090506
    cause := some .jointTort
    causeOn := some 20040830 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2014Da82439
