import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2005-10-28 선고 2005도4462 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2005-10-28_2005도4462.md` (sha256 `6269d62d5fc501ca…`).
문장 대장: `docs/wage36/ledger/2005도4462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do4462

namespace I1

/-!
## 쟁점 2005도4462-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s33] 원문: "공소기각의 판결을 선고하여야 할 것"

이 판결이 스스로 세운 법리로 증명함: bar_retroactive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s27] 원문: "제36조 위반죄가 반의사불벌죄로 개정되었고" -/
  f2 : w.barInForceAtRuling = true
  /-- [s32] 원문: "피고인에 대한 처벌을 원하지 아니한다고 진술한 사실" -/
  f3 : w.noPunishWish = true
  /-- [s32] 원문: "이 사건 공소제기 전인 2004. 1. 9." -/
  f4 : w.wishTiming = some .beforeIndictment
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.listed = none

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  refine exempt_of_barred w ⟨?_, Or.inl hf.f3, Or.inl hf.f4, not_listed_of_none w hf.f5⟩
  simp [BarRegime, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := true
    noPunishWish := true
    wishTiming := some .beforeIndictment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005도4462-2 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s38] 원문: "원심의 증거취사, 사실인정 및 판단은 수긍이 가고"

**미증명** (no_facts): 책임조각(Excused)에는 사용자가 모든 성의와 노력을 다했다는 판단(bestEfforts)도 있어야 하는데, 대법원 판결문은 원심이 '판시와 같은 사실'을 인정했다고만 하고 그 사실이나 노력에 관한 판단 구절을 적지 않았다. 불가피한 사정이 있었다는 원심 판단을 수긍한 구절만 판단 전제로 옮겼다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "적법행위를 기대할 수 없었던 불가피한 사정이 있었다" -/
  a1 : w.impossible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    impossible := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2005Do4462
