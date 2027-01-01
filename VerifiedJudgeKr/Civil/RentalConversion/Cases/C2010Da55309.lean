import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2011-07-28 선고 2010다55309 (부당 이득금)

원문: precedent-kr `민사/대법원/대법원_2011-07-28_2010다55309.md` (sha256 `96c9a56869a64308…`).
문장 대장: `docs/rent21/ledger/2010다55309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2010Da55309

namespace I1

/-!
## 쟁점 2010다55309-1 — 검증용(사후 검증)

법원의 결론: 추정 조성원가로 셈했다는 이유만으로는 산정기준에 어긋나지 않는다
[s28] 원문: "분양전환가격이 그와 같이 산정되었다는 이유로 이 사건 각 분양계약을 무효라고 할 수 없는 바"

이 판결이 스스로 세운 법리로 증명함: estimate_supplied, land_actual_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "주공은 이 사건 택지에 아파트를 신축한 뒤 원고들에게 이를 임대하고" -/
  f1 : w.publicBuilt = some true
  /-- [s24] 원문: "토공이 개발·조성한 대구 북구 구암동 786 칠곡택지개발사업지구 내의 3지구 8블록 대 45,556㎡(이하 ‘이 사건 택지’라고 한다)를 19,921,010,000원에 매수하기로 하는" -/
  f2 : w.land = some .supplied
  /-- [s24] 원문: "이 사건 택지매매계약 체결 당시 사전에 추산한 조성원가인 1㎡ 당 485,874원을 기초로 산정한 것" -/
  f3 : w.estimateUsed = some true
  /-- [s26] 원문: "이 사건 택지의 매매대금을 택지조성사업의 완료 이전에 추산한 조성원가를 기초로 산정" -/
  f4 : w.pricedBeforeDone = some true

theorem holding (w : World) (hf : Findings w) : LandCostIs w .paidPrice ∧ EstimateHarmless w := by
  exact ⟨⟨hf.f1, Or.inl ⟨hf.f2, rfl⟩⟩, hf.f1, hf.f3, Or.inl ⟨hf.f2, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    land := some .supplied
    estimateUsed := some true
    pricedBeforeDone := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다55309-2 — 검증용(사후 검증)

법원의 결론: 그 돈은 택지비에 더할 수 없다
[s35] 원문: "이와 같은 원심의 판단에는 공공건설임대주택의 분양전환시 택지비의 산정에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: installment_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "토공이 개발·조성한 대구 북구 구암동 786 칠곡택지개발사업지구 내의 3지구 8블록 대 45,556㎡(이하 ‘이 사건 택지’라고 한다)를 19,921,010,000원에 매수하기로 하는" -/
  f1 : w.land = some .supplied
  /-- [s35] 원문: "나머지 금액을 6차례에 걸쳐 분할하여 지급함에 따라 토공에 추가로 지급한 약정이자" -/
  f2 : w.landItem = some .installmentInterest

theorem holding (w : World) (hf : Findings w) : w.land = some .supplied ∧ w.landItem ≠ none ∧ ¬ LandAddable w := by
  exact ⟨hf.f1, by simp [hf.f2], by simp [LandAddable, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    land := some .supplied
    landItem := some .installmentInterest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2010Da55309
