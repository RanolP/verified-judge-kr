import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2014-02-27 선고 2013다206795 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2014-02-27_2013다206795.md` (sha256 `06f9794e6b5fc34a…`).
문장 대장: `docs/rent21/ledger/2013다206795.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2013Da206795

namespace I1

/-!
## 쟁점 2013다206795-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s12] 원문: "표준건축비의 범위 내에서 실제로 투입된 건축비를 의미한다고 판단한 것은 정당하고"

**미증명** (no_facts): 법원의 결론은 건축비의 의미에 관한 해석이다. 산정에 쓴 건축비·표준건축비·실제 건축비의 금액이 판결문에 없어 규칙 `CostOk`의 성부를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "임대사업자인 피고가 스스로 택지를 개발하여 공공건설임대주택을 건설한 이 사건" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다206795-2 — 검증용(사후 검증)

법원의 결론: 분양전환가격의 택지비로 볼 금액은 그 기준에 따른 금액이다
[s16] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "임대사업자인 피고가 스스로 택지를 개발하여 공공건설임대주택을 건설한 이 사건" -/
  f1 : w.publicBuilt = some true
  /-- [s15] 원문: "구 임시조치법을 근거 법률로 하여 공공기관인 피고가 스스로 개발한 택지 위에 직접 공공건설임대주택을 건설한 경우" -/
  f2 : w.land = some (.selfDeveloped .slumImprovement)

theorem holding (w : World) (hf : Findings w) : LandCostIs w .actualDevCost := by
  exact ⟨hf.f1, Or.inr ⟨.slumImprovement, hf.f2, Or.inr ⟨by simp [LandAct.HasSupplyPrice], rfl⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    land := some (.selfDeveloped .slumImprovement) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2013Da206795
