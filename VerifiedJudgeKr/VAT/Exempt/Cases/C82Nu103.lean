import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-06-14 선고 82누103 (부과가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-14_82누103.md` (sha256 `8b966dd4eaddc275…`).
문장 대장: `docs/vat26/ledger/82누103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C82Nu103

namespace I1

/-!
## 쟁점 82누103-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s10] 원문: "면세대상에 해당한다고 판단한 조치는 정당하며"

이 판결이 스스로 세운 법리로 증명함: occasionalPerResult
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "매월 원고의 주문성과에 따라 그에 상응하는 수당을 한국지사를 통하여 지급받아 왔다" -/
  f1 : w.payPerResult = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.supplyDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "자유직업에 종사한 것이라고 봄이 타당하므로" -/
  a1 : w.supplierForm = some .individual ∧ w.independentCapacity ∧ w.usesPhysicalFacilities = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have h : OccasionalService w := ⟨ha.a1.1, ha.a1.2.1, hf.f1, ha.a1.2.2, fun ⟨d, hd, _⟩ => by rw [hf.f2] at hd; cases hd⟩
  have hp : PersonalService w := by simp [PersonalService, h]
  simp [Exempt, MainExempt, hp]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payPerResult := true
    supplierForm := some .individual
    independentCapacity := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C82Nu103
