import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1992-10-09 선고 92누10197 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-09_92누10197.md` (sha256 `430125ce52dde3c6…`).
문장 대장: `docs/inh13/ledger/92누10197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C92Nu10197

namespace I2

/-!
## 쟁점 92누10197-2 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s11] 원문: "위 금액을 상속세 과세가액에 산입하여 한 이 사건 과세처분이 적법하다고 판시하고 있는바, 기록에 의하여 살펴보면 원심의 위와 같은 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: usage_debt_unconfirmed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31 법률 제4283호로 개정되기 전의 것) 제7조의2" -/
  f1 : w.lawBefore = some 4283
  /-- [s12] 원문: "피상속인인 위 이태훈가 그 소유의 이 사건 암사동 대지를 생전 처분한 데 따른 매각대금" -/
  f2 : w.source = .disposal
  /-- [s11] 원문: "피상속인인 위 소외 2가 상속개시 전 1년 이내에 처분한 이 사건 암사동 대지" -/
  f3 : w.actTiming = .within 1
  /-- [s11] 원문: "상속개시 전 1년 이내에 처분한 이 사건 암사동 대지의 매각대금 중 과세가액에 산입된 금 225,000,000원" -/
  f4 : ∃ n, w.amt1y = some n ∧ 225000000 ≤ n
  /-- [s12] 원문: "이호석 등에게 입금교부되었음을 알 수 있을 뿐이고, 나아가 원고들의 위 주장과 같이 위 이태훈의 위 강홍수, 이호석 등에 대한 각 금전채무의 존재사실이 구체적으로 확인되지 않는 터이므로" -/
  f5 : w.spent = .debtUnconfirmed

theorem holding (w : World) (hf : Findings w) : Presumed w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_⟩, by simp [UsageUnclear, hf.f5]⟩
  · simp [Old0, verIn, hf.f1]
  · simp [ActWithin, hf.f3]
  · obtain ⟨n, hn, hle⟩ := hf.f4
    exact ⟨n, by simp [Net1, Net, hf.f2, hn], Int.le_trans (by decide : (50000000 : Int) ≤ 225000000) hle⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283
    source := .disposal
    actTiming := .within 1
    amt1y := some 225000000
    spent := .debtUnconfirmed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C92Nu10197
