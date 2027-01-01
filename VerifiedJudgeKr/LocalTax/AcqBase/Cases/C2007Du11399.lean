import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2008-03-14 선고 2007두11399 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-03-14_2007두11399.md` (sha256 `31bdad2cd76dbf4c…`).
문장 대장: `docs/acq10/ledger/2007두11399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2007Du11399

namespace I1

/-!
## 쟁점 2007두11399-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s13] 원문: "이 사건 부과처분은 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: book_at_deemed, book_gross
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 1. 5. 법률 제7332호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 7332
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "과점주주가 된 원고들이 취득한 것으로 보는 이 사건 차량" -/
  f3 : w.cause = some .majorShareholder
  /-- [s13] 원문: "이 사건 차량의 과세표준액을 그 취득의제 당시 감가상각비가 반영되지 아니한 주식회사 세정여행사의 재무제표상 취득가액으로 하여 산정한 이 사건 부과처분" -/
  f4 : w.basis = some .bookTotal
  /-- [s13] 원문: "그 취득의제 당시 감가상각비가 반영되지 아니한 주식회사 세정여행사의 재무제표상 취득가액으로 하여 산정한" -/
  f5 : w.bookGrossAtDeemed = some true

theorem holding (w : World) (hf : Findings w) : ShareholderOk w := by
  exact ⟨hf.f3, hf.f4, Or.inr hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7332
    cause := some .majorShareholder
    basis := some .bookTotal
    bookGrossAtDeemed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2007Du11399
