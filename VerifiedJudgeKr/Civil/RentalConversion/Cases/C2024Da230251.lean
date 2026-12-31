import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2024-07-25 선고 2024다230251 (소유권이전등기[전용면적 85㎡ 초과 공공건설임대주택 분양전환 시 분양전환가격 산정 절차])

원문: precedent-kr `민사/대법원/대법원_2024-07-25_2024다230251.md` (sha256 `9340169b8ce71b87…`).
문장 대장: `docs/rent21/ledger/2024다230251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2024Da230251

namespace I1

/-!
## 쟁점 2024다230251-1 — 검증용(사후 검증)

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s28] 원문: "규율에서 제외되어 그 분양전환가격을 공공주택사업자가 자율적으로 정할 수 있고"

**미증명** (rule_gap): 다툰 점은 85㎡ 초과 주택의 분양전환에 감정평가법인 선정과 이의절차 규정이 적용되는가이고(s29, s30), 가격 산정기준의 규율에서 제외된다는 것은 법원이 그 이유로 말한 것이다(s28). 규칙에는 감정평가 절차가 없다. 가격 상한의 두 경로가 서지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "전용면적 85㎡를 초과하는 공공건설임대주택인 이 사건 각 부동산" -/
  f1 : w.over85 = some true
  /-- [s29] 원문: "공공건설임대주택인 이 사건 각 부동산" -/
  f2 : w.publicBuilt = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ CapApplies w ∧ ¬ ThirdPriceRule w := by
  have h := not_regulated_of_large w hf.f1
  exact ⟨fun k => h (Or.inl k), fun k => h (Or.inr k)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    over85 := some true
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다230251-2 — 검증용(사후 검증)

법원의 결론: 감정평가법인 선정과 이의절차의 규정이 적용되지 않는다
[s29] 원문: "구 「공공주택 특별법」 제50조의3 제3항 및 구 「공공주택 특별법 시행령」 제56조 제1항, 제4항, 제5항, 제6항이 적용되지 않는다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: large_no_appraisal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "전용면적 85㎡를 초과하는 공공건설임대주택인 이 사건 각 부동산" -/
  f1 : w.over85 = some true
  /-- [s29] 원문: "공공건설임대주택인 이 사건 각 부동산" -/
  f2 : w.publicBuilt = some true

theorem holding (w : World) (hf : Findings w) : w.over85 = some true ∧ ¬ AppraisalProcedure w := by
  refine ⟨hf.f1, ?_⟩
  rintro ⟨-, -, h⟩
  simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    over85 := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2024Da230251
