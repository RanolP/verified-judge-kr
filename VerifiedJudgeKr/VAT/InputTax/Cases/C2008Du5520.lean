import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2010-08-19 선고 2008두5520 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-08-19_2008두5520.md` (sha256 `bb0dc3962fb7c838…`).
문장 대장: `docs/vat17/ledger/2008두5520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2008Du5520

namespace I1

/-!
## 쟁점 2008두5520-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s11] 원문: "‘사실과 다른 세금계산서’에 해당하지 아니한다"

**미증명** (rule_conflict): 법원은 교부특례(시행령 제54조 제3호)에 따라 교부한 세금계산서는 사실과 다른 것이 아니라고 보았다. 인정사실에 규칙을 적용하면 `WrongPeriod w ∧ ¬ ProvisoExcused w`(2013년 전 공급분은 교부특례가 단서에 없다)가 서서 반대 결론이 된다. 법원 방향(`Excused w`)에 필요한 "거래사실이 확인"된다는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산의 공급시기인 2005. 6. 21.이 속하는 달의 다음달 10일 이내인 2005. 7. 9. 작성·교부되었으므로" -/
  f1 : w.issuedByNext10th = some true
  /-- [s10] 원문: "발행일자가 2005. 6. 21.과 2005. 6. 30.로 소급하여 작성된" -/
  f2 : w.writtenPeriod = some 20051
  /-- [s11] 원문: "이 사건 부동산의 공급시기인 2005. 6. 21." -/
  f3 : w.supplyYear = some 2005
  /-- [s11] 원문: "이 사건 부동산의 공급시기인 2005. 6. 21." -/
  f4 : w.supplyPeriod = some 20051
  /-- [s11] 원문: "2005. 7. 9. 작성·교부되었으므로" -/
  f5 : w.issuedPeriod = some 20052
  /-- [s10] 원문: "그 공급시기가 속하는 과세기간이 경과한 후인 2005. 7. 9." -/
  f6 : w.issuedAfterPeriod = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedByNext10th := some true
    writtenPeriod := some 20051
    supplyYear := some 2005
    supplyPeriod := some 20051
    issuedPeriod := some 20052
    issuedAfterPeriod := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2008Du5520
