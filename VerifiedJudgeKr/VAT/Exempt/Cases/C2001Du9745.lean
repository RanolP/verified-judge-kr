import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2003-03-11 선고 2001두9745 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-03-11_2001두9745.md` (sha256 `ff3ab8d70f4a08d5…`).
문장 대장: `docs/vat26/ledger/2001두9745.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2001Du9745

namespace I1

/-!
## 쟁점 2001두9745-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s8] 원문: "순수하게 저작권자 개인으로부터 제공된 인적용역이라 할 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "원고가 소외 회사에 저작권 사용료를 지급한 사실" -/
  f2 : w.activity = .copyrightRoyalty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 번역출판계약은 원고와 소외 회사 사이에 체결된 것이고 그 저작권 사용료 역시 원서의 번역출판에 대한 대가로 소외 회사에게 귀속된 것으로 봄이 상당하다고 할 것이므로" -/
  a1 : w.supplierForm = some .corporation

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ PersonalService w := by
  simp [PersonalService, OccasionalService, PerformancePayService, ha.a1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplierForm := some .corporation
    activity := .copyrightRoyalty }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2001Du9745
