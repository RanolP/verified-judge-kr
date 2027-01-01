import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2004-11-26 선고 2003두1905 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-26_2003두1905.md` (sha256 `5f27798f68f45ea5…`).
문장 대장: `docs/vat17/ledger/2003두1905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2003Du1905

namespace I1

/-!
## 쟁점 2003두1905-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s15] 원문: "위 세금계산서에 의한 매입세액은 매출세액에서 공제되어서는 아니 된다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: wrong_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그 과세기간이 경과한 후에 서울지방국세청장의 세무조사과정에서" -/
  f1 : w.issuedAfterPeriod = some true
  /-- [s15] 원문: "1998년 제1기에 세금계산서의 수수 없이 원교희로부터 경유를 공급받아" -/
  f2 : w.supplyPeriod = some 19981
  /-- [s15] 원문: "1998년 제1기에 세금계산서의 수수 없이 원교희로부터 경유를 공급받아" -/
  f3 : w.supplyYear = some 1998
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.issuedByNext10th = none

theorem holding (w : World) (hf : Findings w) : WrongPeriod w ∧ ¬ ProvisoExcused w := by
  refine ⟨Or.inl hf.f1, ?_⟩
  simp [ProvisoExcused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed, IssueSpecialExcused, hf.f1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedAfterPeriod := some true
    supplyPeriod := some 19981
    supplyYear := some 1998 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2003Du1905
