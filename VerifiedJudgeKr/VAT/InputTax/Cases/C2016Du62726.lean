import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2019-08-30 선고 2016두62726 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-08-30_2016두62726.md` (sha256 `7d10c5da2a073610…`).
문장 대장: `docs/vat17/ledger/2016두62726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du62726

namespace I2

/-!
## 쟁점 2016두62726-2 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제한다
[s33] 원문: "그 매입세액은 매출세액에서 공제될 수 있다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: borrowed_number
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 사업장에 대하여 원고는 각 가맹점별로 직원 명의의 개인 사업자등록을 하고" -/
  f1 : w.numberInOtherName = some true
  /-- [s10] 원문: "그 사업자등록에 따라 세금계산서를 수수하여 부가가치세를 신고·납부하였다" -/
  f2 : w.vatFiledUnderIt = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "이를 자신의 계산과 책임으로 직접 운영하면서" -/
  a1 : w.ownAccount

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BorrowedNumber w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2008
    numberInOtherName := some true
    vatFiledUnderIt := some true
    ownAccount := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2016Du62726
