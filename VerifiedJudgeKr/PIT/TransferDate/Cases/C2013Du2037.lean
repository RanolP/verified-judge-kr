import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2014-06-12 선고 2013두2037 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-12_2013두2037.md` (sha256 `6b0a72e2fb3a852a…`).
문장 대장: `docs/pit98/ledger/2013두2037.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2013Du2037

namespace I1

/-!
## 쟁점 2013두2037-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s19] 원문: "원고에게 2006년 귀속 양도소득세를 부과한 이 사건 처분이 위법하다고 판단하였으니, 원심의 이러한 판단에는"

이 판결이 스스로 세운 법리로 증명함: due_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제98조" -/
  f1 : w.lawBefore = some 9897
  /-- [m1] 원문: "구 소득세법 시행령(2008. 2. 29. 대통령령 제20720호로 개정되기 전의 것) 제162조 제1항" -/
  f2 : w.decreeBefore = some 20720
  /-- [s11] 원문: "2006. 12. 22. 원고에게 잔금 2,000만 원을 지급하였던 사실" -/
  f3 : w.paid = some 20061222
  /-- [s19] 원문: "원고에게 2006년 귀속 양도소득세를 부과한 이 사건 처분" -/
  f4 : w.premise = some (.inYear 2006)
  /-- [s11] 원문: "잔금 2,000만 원은 ‘사업승인 후 15일 내’에 각 지급받기로 약정" -/
  f5 : w.lastDue = some .contingent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "잔금 2,000만 원은 거래관행상 대금이 모두 지급된 것으로 볼 수 있을 정도로 적은 금액이라고 보기도 어렵다" -/
  a1 : ¬ w.nearlyPaid 20000411

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : (¬ PaymentExcepted w → Lawful w) ∧ (∀ d, ¬ Installment w d) ∧ ¬ w.nearlyPaid 20000411 := by
  refine ⟨fun h => (Timing.pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 20061222 hf.f3)).lawful hf.f4 (by simp [Premise.Fits]), ?_, ha.a1⟩
  intro d ⟨_, h⟩
  have hs : ∀ s n, ¬ InstSpan w s n := by
    intro s n
    cases s <;> simp [InstSpan, hf.f5]
  simp [hs] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9897
    decreeBefore := some 20720
    paid := some 20061222
    premise := some (.inYear 2006)
    lastDue := some .contingent }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2013Du2037
