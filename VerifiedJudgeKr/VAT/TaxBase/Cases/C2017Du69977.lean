import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2021-07-08 선고 2017두69977 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-07-08_2017두69977.md` (sha256 `b2b2ce62f944f273…`).
문장 대장: `docs/vat29/ledger/2017두69977.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du69977

namespace I1

/-!
## 쟁점 2017두69977-1 — 검증용(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s23] 원문: "임대용역의 시가라고 단정할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 1이 특수관계인인 진미선개발에 시가보다 낮은 가격으로 이 사건 건물에 관한 임대용역을 제공하였다고 보고" -/
  f1 : w.setting = .relatedLease
  /-- [s13] 원문: "임대용역의 시가가 진미선개발이 받은 전대료 상당액이라는 전제하에" -/
  f2 : w.basis = .otherDealPrice
  /-- [s21] 원문: "종전과 달리 임차인인 진미선개발이 이 사건 건물의 시설보수ㆍ유지업무를 담당하고, 이 사건 건물에 관한 세금과 공과금 등을 부담하며, 세입자와의 분쟁을 해결하고 그에 따른 모든 책임을 지기로 약정한 사실" -/
  f3 : w.otherDealDiffers = some true
  /-- [s23] 원문: "이러한 비용과 책임 등에 대한 고려 없이" -/
  f4 : w.differenceAdjusted = some false

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp only [MethodAllowed, hf.f1, hf.f2]
  intro h
  rcases h with h | ⟨h, _⟩ | ⟨_, h⟩
  · simp at h
  · simp at h
  · exact h.1 ⟨hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .relatedLease
    basis := .otherDealPrice
    otherDealDiffers := some true
    differenceAdjusted := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2017Du69977
