import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1988-03-22 선고 87누416 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-03-22_87누416.md` (sha256 `5cb9d73e41421842…`).
문장 대장: `docs/vat26/ledger/87누416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C87Nu416

namespace I1

/-!
## 쟁점 87누416-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s12] 원문: "판시한 조처는 정당하고"

**미증명** (no_facts): (타)목은 개인이 독립된 자격으로 물적시설 없이 하는 순수 노동용역(82누312 법리)이어야 하는데, 원고가 개인으로서 인적·물적 시설 없이 일했다는 인정사실·판단 구절이 없다. 법원은 실적에 따른 수수료만 확정했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "광고를 모집하여 주거나 광고료를 수금, 납부해 주는 등의 일을 하여 주고 그 대가로 같은 회사로부터 그 실적에따라 약정비율에 따른 수수료를 그때 그때 지급 받아온" -/
  f1 : w.payPerResult = true
  /-- [s12] 원문: "광고를 모집" -/
  f2 : w.activity = .adSolicitation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.supplierForm = some .individual → w.independentCapacity → w.usesPhysicalFacilities = false → w.supplyDate = none → Exempt w := by
  intro h1 h2 h3 h4
  have h : OccasionalService w := ⟨h1, h2, hf.f1, h3, fun ⟨d, hd, _⟩ => by rw [h4] at hd; cases hd⟩
  have hp : PersonalService w := by simp [PersonalService, h]
  simp [Exempt, MainExempt, hp]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payPerResult := true
    activity := .adSolicitation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C87Nu416
