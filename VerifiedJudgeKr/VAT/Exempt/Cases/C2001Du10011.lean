import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2003-04-08 선고 2001두10011 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-04-08_2001두10011.md` (sha256 `3f2ea9506d455c8c…`).
문장 대장: `docs/vat26/ledger/2001두10011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2001Du10011

namespace I1

/-!
## 쟁점 2001두10011-1 — 보정용

법원의 결론: 면세 대상이다
[s8] 원문: "차도선형(渡船型)여객선은 위의 면세 제외사유인 선박에 해당되지 아니한다"

이 판결이 스스로 세운 법리로 증명함: carFerry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "섬의 주민이 육지로 왕래하는 교통수단으로 사용되는" -/
  f1 : w.activity = .passengerTransport
  /-- [s8] 원문: "차량 탑재구역이 상시 개방되어" -/
  f2 : w.vehicleDeckRestricted = some false
  /-- [s8] 원문: "승객과 차량의 승·하선이" -/
  f3 : w.carriesVehicles = true

theorem holding (w : World) (hf : Findings w) : w.otherExcludedCarrier ≠ some true → Exempt w := by
  intro hc
  have h : TransportExempt w := Or.inl ⟨hf.f1, by simp [CarFerry, hf.f2], hc⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .passengerTransport
    vehicleDeckRestricted := some false
    carriesVehicles := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2001Du10011
