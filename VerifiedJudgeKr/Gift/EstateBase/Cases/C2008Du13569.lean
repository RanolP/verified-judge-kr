import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2008-11-27 선고 2008두13569 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-11-27_2008두13569.md` (sha256 `328dbdeb99b0fc04…`).
문장 대장: `docs/inh13/ledger/2008두13569.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2008Du13569

namespace I1

/-!
## 쟁점 2008두13569-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s17] 원문: "이 사건 제1 채무가 상속재산가액에서 공제되어야 한다는 원고들의 주장을 배척하였는바, 앞서 본 법리와 기록에 비추어 보면, 이와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: named_borrower
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "신한은행으로부터 대출받은 250,000,000원의 채무(이하 ‘이 사건 제1 채무’라 한다) 중 피고가 상속세 과세가액에서 제외한 125,000,000원(망인의 지분 상당액)을 초과하는 부분은 그 채무명의자가 망인이 아닐 뿐만 아니라" -/
  f1 : w.item = .bankLoan false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 대출금의 사용처와 담보로 제공된 부동산의 사용·수익관계 등에 비추어 보더라도 망인의 채무라고 보기 어렵다고 보아" -/
  a1 : w.owed = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deductible w := by
  apply not_deductible_of_not_resident_rule
  simp [ResidentDeduction, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .bankLoan false
    owed := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두13569-2 — 보정용

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s26] 원문: "이 사건 제3 채무는 이 사건 상속개시일 현재 망인이 종국적으로 부담하여 이행하여야 할 것이 확실한 채무로서 상속재산가액에서 공제되어야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: named_borrower
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 제3 채무의 대출명의자는 망인이고" -/
  f1 : w.item = .bankLoan true
  /-- [s18] 원문: "망인 명의로 대출받은 300,000,000원 중 미상환금 140,000,000원의 채무" -/
  f2 : w.loanUnpaid = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "망인 명의의 위 대출계약이 통정허위표시로서 무효라거나 채무의 귀속에 관한 별도의 약정이 존재한다고 볼 아무런 자료도 없는 이상" -/
  a1 : ¬ w.sideDeal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ResidentDeduction w := by
  simp only [ResidentDeduction, hf.f1]
  exact Or.inl ⟨trivial, ha.a1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .bankLoan true
    loanUnpaid := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C2008Du13569
