import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2005-06-23 선고 2004두10425 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-06-23_2004두10425.md` (sha256 `1a1fc93a6f00ecff…`).
문장 대장: `docs/vat17/ledger/2004두10425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2004Du10425

namespace I1

/-!
## 쟁점 2004두10425-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s23] 원문: "매출세액에서 공제되어서는 아니된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: wrong_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "공급시기가 속한 과세기간이 경과한 이후인 2000. 8. 19.에야" -/
  f1 : w.issuedAfterPeriod = some true
  /-- [s23] 원문: "재화의 공급시기가 2000. 1. 21.인" -/
  f2 : w.supplyYear = some 2000
  /-- [s23] 원문: "2000. 8. 19.에야 작성일자를 2000. 1. 21.로 소급하여 작성한 이 사건 세금계산서를 교부받아" -/
  f3 : w.issuedByNext10th = some false

theorem holding (w : World) (hf : Findings w) : WrongPeriod w ∧ ¬ ProvisoExcused w := by
  refine ⟨Or.inl hf.f1, ?_⟩
  simp [ProvisoExcused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed, IssueSpecialExcused, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedAfterPeriod := some true
    supplyYear := some 2000
    issuedByNext10th := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2004Du10425
