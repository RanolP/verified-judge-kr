import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-08-31 선고 2021다279712 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-08-31_2021다279712.md` (sha256 `c831baaa4ae44ebb…`).
문장 대장: `docs/rent21/ledger/2021다279712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2021Da279712

namespace I1

/-!
## 쟁점 2021다279712-1 — 검증용(사후 검증)

법원의 결론: 매도청구권이 없다
[s21] 원문: "원고들은 위와 같은 매도청구권을 행사할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "임대사업자인 피고가 분양전환승인을 신청한 이 사건 제1, 2 임대주택" -/
  f1 : w.approvalByTenant = some false
  /-- [s9] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f2 : w.publicBuilt = some true
  /-- [s13] 원문: "피고는 2019. 5. 22. 속초시장으로부터 이 사건 제1, 2 임대주택에 관하여 분양전환승인을 받았는데" -/
  f3 : w.approvalDate = some 20190522

theorem holding (w : World) (hf : Findings w) : ¬ SellClaim w := by
  rintro ⟨-, -, h, -⟩
  simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approvalByTenant := some false,
    publicBuilt := some true,
    approvalDate := some 20190522 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다279712-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s22] 원문: "원고들이 피고에게 우선 분양전환을 신청한 때라고 보는 것이 타당하고"

**미증명** (rule_gap): 대법원은 임대사업자가 승인을 신청한 경우 제4호의 "분양전환 당시"는 임차인이 우선 분양전환을 신청한 때라고 결론을 냈다. 규칙은 분양전환 당시의 소유·거주를 이미 정해진 값으로만 받고 그 기준시점을 어떻게 정하는지는 담고 있지 않으며 이에 맞는 목표도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다279712-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s26] 원문: "환송 후 원심으로서는 이에 대하여 심리할 필요가 있음을 덧붙여 둔다"

**미증명** (court_undetermined): 대법원은 원심이 기준시점을 잘못 잡았다고 파기환송하면서, 원고들이 신청 당시 요건을 갖추었는지와 분양전환이 완료되지 않아 개정 공공주택 특별법이 적용되는지에 관해 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s9] 원문: "원고들은 선착순의 방법으로 입주자로 선정되었고" -/
  f2 : w.route = some .firstCome
  /-- [s13] 원문: "피고는 2019. 5. 22. 속초시장으로부터 이 사건 제1, 2 임대주택에 관하여 분양전환승인을 받았는데" -/
  f3 : w.approvalDate = some 20190522

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    route := some .firstCome,
    approvalDate := some 20190522 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.RentalConversion.Cases.C2021Da279712
