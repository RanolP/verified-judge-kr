import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1995-12-26 선고 95누3589 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-26_95누3589.md` (sha256 `b444068a6d594687…`).
문장 대장: `docs/cit52/ledger/95누3589.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu3589

namespace I1

/-!
## 쟁점 95누3589-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s17] 원문: "구 법인세법시행령 제47조의 규정을 적용할 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: old_art47_free_loan
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 법인세법시행령(1991. 12. 31. 대통령령 제13541호로 개정되기 전의 것) 제47조 제1항" -/
  f1 : w.decreeBefore = some 13541
  /-- [s32] 원문: "원고 회사에 도급을 한 공사대금을 계약상의 약정기일에 지급하지 못하고" -/
  f2 : w.form = .nonCollection
  /-- [s16] 원문: "원고 회사는 그 출자자인 소외 세계기독교통일신령협회 유지재단과의 사이에 이 사건 공사도급계약을 체결함에 있어서" -/
  f3 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s16] 원문: "그 공사대금의 지급을 3개월 이상 지체할 때에는 단자회사의 금리를 가산하여 지급받는 것으로 약정하였다는 것이므로" -/
  f4 : w.interestAgreed = some true

theorem holding (w : World) (hf : Findings w) : Art47Inapplicable w := by
  exact ⟨by simp [decreeLacks, hf.f1], Or.inr hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13541
    form := .nonCollection
    tiesFromTaxpayer := [.shareholder {}]
    interestAgreed := some true }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨{}, by simp [model]⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C95Nu3589
