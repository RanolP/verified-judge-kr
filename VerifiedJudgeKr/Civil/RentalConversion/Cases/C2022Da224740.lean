import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-23 선고 2022다224740 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2022다224740.md` (sha256 `cf77594bc5716fad…`).
문장 대장: `docs/rent21/ledger/2022다224740.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2022Da224740

namespace I1

/-!
## 쟁점 2022다224740-1 — 검증용(사후 검증)

법원의 결론: 그 법이 적용된다
[s28] 원문: "원고를 공공주택특별법상 우선 분양전환 대상자로 판단한 것에는 개정 공공주택특별법 제50조의3 제1항 제1호 (라)목의 ‘선착순의 방법으로 해당 임대주택의 입주자로 선정된 자’ 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "분양전환 자격에 관한 다툼으로 임대사업자와 임차인 간의 분양전환이 완료되지 않은 상태이므로" -/
  f1 : w.basis = some .pending2021
  /-- [s13] 원문: "영무건설이나 피고가 「공공주택 특별법」상의 공공주택사업자에 해당하지 않으므로" -/
  f2 : w.publicOperator = some false

theorem holding (w : World) (hf : Findings w) : Governs w .pub2021 := by
  simp [Governs, basisLaw, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .pending2021,
    publicOperator := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다224740-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s28] 원문: "입주 전 해지 세대 입주자로서 구 주택공급규칙 제10조 제6항에 따라 선착순의 방법으로 입주자로 선정된 바 없는 원고를 공공주택특별법상 우선 분양전환 대상자로 판단한 것에는"

**미증명** (vocab_gap): 입주 전에 임대차계약이 해지된 주택에 새로 선정된 임차인이라는 사실을 Route의 어느 값으로도 그대로 옮길 수 없다. afterCancel은 당첨이 취소된 부적격자의 주택, vacated는 입주자가 퇴거해 명도된 주택이라 판결문의 사실(입주 전 해지)과 다르다. 선착순 입주자인지가 다툰 점이므로 선착순이 아니라는 대법원의 판단을 전제로 받으면 순환이다. 또 부친의 주택소유와 무상전대는 피고가 자격이 없다고 본 이유로만 적혀 있어 인정사실로 쓸 수 없고, 입주 당시 주택 소유에 관한 인정도 없어 다른 호의 자격도 부정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s15] 원문: "임대사업자와 임차인 간의 분양전환이 완료되지 않은 상태이므로" -/
  f2 : w.basis = some .pending2021
  /-- [s13] 원문: "영무건설이나 피고가 「공공주택 특별법」상의 공공주택사업자에 해당하지 않으므로" -/
  f3 : w.publicOperator = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    basis := some .pending2021,
    publicOperator := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2022Da224740
