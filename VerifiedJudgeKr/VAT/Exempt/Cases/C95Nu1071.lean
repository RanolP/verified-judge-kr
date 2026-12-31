import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1996-11-22 선고 95누1071 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-11-22_95누1071.md` (sha256 `4eb4bb8d3a470bca…`).
문장 대장: `docs/vat26/ledger/95누1071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu1071

namespace I4

/-!
## 쟁점 95누1071-4 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s31] 원문: "면세대상인 인적 용역에 해당하지 아니한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고가 소외 포항종합제철주식회사 등과의 사이에 플랜트공급계약을 체결하고 각종 기자재 등을 공급함에 있어 그 기술감독 등의 인적 용역도 공급한 것" -/
  f1 : w.serviceWithPlantSupply = some true

theorem holding (w : World) (hf : Findings w) : ¬ QualifiedTechBusiness w := by
  intro h
  exact h.2.2.2.2 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .technicalService
    serviceWithPlantSupply := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Exempt.Cases.C95Nu1071
