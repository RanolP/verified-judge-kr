import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-04-27 선고 2020도10392 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2023-04-27_2020도10392.md` (sha256 `b89050298694cbbc…`).
문장 대장: `docs/wage36/ledger/2020도10392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2020Do10392

namespace I1

/-!
## 쟁점 2020도10392-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "원심이 피고인을 근로기준법에서 정한 사용자로 보아 유죄로 인정한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: actual_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제36조" -/
  f1 : w.charge = .lsa
  /-- [s7] 원문: "그 산하에 있는 △△요양병원의 운영 전반을 관장하면서" -/
  f2 : w.runsBusiness = true
  /-- [s7] 원문: "근로자들을 채용하고 급여를 지급하는 등 그 사업을 경영하여 온 사실" -/
  f3 : w.setsLabor = true

theorem holding (w : World) (hf : Findings w) : Employer w := by
  have _ := hf.f1
  exact Or.inr (Or.inl (Or.inr (Or.inl ⟨hf.f2, hf.f3⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    runsBusiness := true
    setsLabor := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2020Do10392
