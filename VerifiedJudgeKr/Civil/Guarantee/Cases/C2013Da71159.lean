import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2013-12-12 선고 2013다71159 (보증채무금)

원문: precedent-kr `민사/대법원/대법원_2013-12-12_2013다71159.md` (sha256 `efb2ac6912209344…`).
문장 대장: `docs/guar428/ledger/2013다71159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2013Da71159

namespace I1

/-!
## 쟁점 2013다71159-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "피고가 사업을 영위하기 위하여 이 사건 건물을 신축한 것인지 여부에 관하여 심리한 후 이 사건 보증에 대하여 보증인보호법이 적용되는지를 판단하여야 할 것임에도"

**미증명** (court_undetermined): 법원이 피고가 사업을 영위하기 위해 건물을 신축했는지 심리하지 않았다는 이유로 파기환송해 특별법이 적용되는지 정하지 않았다. 피고의 사업과 관련된 채무일 '가능성이 있다'고만 했으므로 otherExcluded를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소외 1의 원고에 대한 이형철근대금 지급채무를 연대보증" -/
  f1 : w.personal = true
  /-- [s11] 원문: "이형철근대금 지급채무" -/
  f2 : w.moneyDebt = true
  /-- [s12] 원문: "건축업자인 소외 2" -/
  f3 : w.debtorEnterprise = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.personal = true ∧ w.moneyDebt = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtorEnterprise := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2013Da71159
