import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2018-06-15 선고 2017두73068 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-15_2017두73068.md` (sha256 `4bbe32ff1799fc87…`).
문장 대장: `docs/nts45/ledger/2017두73068.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du73068

namespace I1

/-!
## 쟁점 2017두73068-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s22] 원문: "2012년 귀속 종합부동산세에 관하여는 그 법정신고기한인 2012. 9. 30.부터 5년 이내인 2017. 9. 30.까지, 2013년 귀속 종합부동산세에 관하여는 그 법정신고기한인 2013. 9. 30.부터 5년 이내인 2018. 9. 30.까지 각 통상의 경정청구를 할 수 있다고 봄이 타당하다"

**미증명** (rule_gap): 쟁점은 합산배제신고서를 기한까지 낸 납세의무자가 제45조의2 제1항 본문의 청구권자인지다. 법원은 종합부동산세를 신고납부한 납세의무자와 '마찬가지로' 청구할 수 있다고 했는데(s15, s22), 규칙의 Filer1은 과세표준신고서를 법정신고기한까지 제출한 사실(filing = some .onTime)을 요구하고 합산배제신고서 제출을 그와 같게 보는 법리가 없다. 원고가 낸 것은 과세표준신고서가 아니라 합산배제신고서이므로(s17) filing을 옮기지 않았다. CptFiler(제6항)는 납부기한이 2018. 1. 1. 이후여야 해서 해당하지 않는다. 또 피고의 부과(s18)가 '증액 결정·경정'(increaseDate)인지 판결문이 말하지 않아 ProvisoApplies 여부를 정하지 못해 OrdinaryTimely w도 끌어내지 않았다. 법원이 법정신고기한이라고 판단한 2012. 9. 30.(판단 전제 a1)에서 센 본문의 기간(5년) 안에 2015. 11. 2. 청구가 있다는 점과 청구 대상 해당만 부분 증명했다. 2013년 귀속분(법정신고기한 2013. 9. 30.)도 같은 구조이나 World의 연도·기한 필드가 하나라 2012년 귀속분만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2012년 귀속 종합부동산세에 관하여는" -/
  f1 : w.taxYear = some 2012
  /-- [s20] 원문: "원고는 2015. 11. 2. 피고에게" -/
  f2 : w.claimDate = some 20151102
  /-- [s20] 원문: "위 각 종합부동산세 등의 감액경정청구" -/
  f3 : w.subject = .tax
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.addlDue = none
  /-- [s22] 원문: "이를 반영한 납세고지서에 따른 종합부동산세를 아무런 이의 없이 납부하였으므로" -/
  f5 : w.cptBilled = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "그 법정신고기한인 2012. 9. 30.부터" -/
  a1 : w.due = some 20120930

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∃ b c, BaseDue w b ∧ w.claimDate = some c ∧ Within w b c) ∧ SubjectCovered w := by
  refine ⟨⟨20120930, 20151102, Or.inr ⟨hf.f4, ha.a1⟩, hf.f2, Or.inr ⟨Or.inr ⟨2012, hf.f1, by decide⟩, by decide⟩⟩, ?_⟩
  simp only [SubjectCovered, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2012
    due := some 20120930
    claimDate := some 20151102
    subject := .tax
    cptBilled := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du73068
