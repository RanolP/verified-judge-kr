import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2006-01-26 선고 2005두14608 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2005두14608.md` (sha256 `0b9a33edd3892542…`).
문장 대장: `docs/vat17/ledger/2005두14608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2005Du14608

namespace I1

/-!
## 쟁점 2005두14608-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s9] 원문: "매입세액 공제를 받을 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: rental_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물의 소재지인 신규사업장" -/
  f1 : w.rentalSite = some .second
  /-- [s9] 원문: "기존사업장의 등록번호를 기재하였으므로" -/
  f2 : w.numberOffice = some .main
  /-- [s11] 원문: "원고가 단독으로 영위하는 기존사업장과 원고 등이 공동으로 영위하는 신규사업장" -/
  f3 : w.sameProprietor = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.byMistake = none

theorem holding (w : World) (hf : Findings w) : WrongRentalOffice w := by
  exact ⟨hf.f3, by simp [MistakeExcused, hf.f4], .second, .main, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rentalSite := some .second
    numberOffice := some .main
    sameProprietor := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2005Du14608
