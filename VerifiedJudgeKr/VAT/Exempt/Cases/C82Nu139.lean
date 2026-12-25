import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-07-26 선고 82누139 (개인영업세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-26_82누139.md` (sha256 `75921e95bb981462…`).
문장 대장: `docs/vat26/ledger/82누139.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C82Nu139

namespace I1

/-!
## 쟁점 82누139-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s18] 원문: "고 판단한 조치는 정당하고"

**미증명** (no_facts): (타)목은 개인이 독립된 자격으로 물적시설 없이 하는 순수 노동용역(82누312 법리)이어야 한다. 판결은 '자유직업에 종사한 것'이라는 성격 규정만 말하고 개인·독립·물적시설 없음을 따로 인정하지 않는다. 확정 사실에는 원고가 대여받은 활동장비와 견본책자를 사용해 자기 경비로 주문을 받았다는 것이 있는데, 그것이 물적 설비인지 아닌지는 말하지 않는다. '자유직업'이라는 이름 하나를 세 요건으로 쪼개 받으면 결론을 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 보수로 계약금액의 17% 내지 23%를 송금받아 이중 계약금액의 3% 내지 6% 상당액을 공제하고 그 나머지를 원고에게 지급하여 왔다" -/
  f1 : w.payPerResult = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.supplyDate = none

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
    payPerResult := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C82Nu139
