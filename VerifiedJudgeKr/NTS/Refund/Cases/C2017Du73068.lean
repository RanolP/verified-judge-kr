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

이 판결이 스스로 세운 법리로 증명함: exclusion_filer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2012년 귀속 및 2013년 귀속 종합부동산세 등" -/
  f1 : w.taxYear = some 2012 ∨ w.taxYear = some 2013
  /-- [s20] 원문: "원고는 2015. 11. 2. 피고에게" -/
  f2 : w.claimDate = some 20151102
  /-- [s20] 원문: "위 각 종합부동산세 등의 감액경정청구" -/
  f3 : w.subject = .tax
  /-- [s17] 원문: "피고에게 자신이 보유한 합산배제 대상주택에 관한 합산배제신고서를 제출하였다" -/
  f4 : w.claimant = .taxpayer
  /-- [s22] 원문: "구 종합부동산세법 제8조 제3항에서 정한 법정신고기한까지 합산배제신고서를 제출하고" -/
  f5 : w.exclusionOnTime = some true
  /-- [s22] 원문: "이를 반영한 납세고지서에 따른 종합부동산세를 아무런 이의 없이 납부하였으므로" -/
  f6 : w.exclusionTaxPaid = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.increaseDate = none

theorem holding (w : World) (hf : Findings w) : ExclusionFilerClaim w := by
  refine ⟨hf.f4, hf.f5, hf.f6, ?_, not_proviso_of_no_increase w hf.f7, ?_⟩
  · simp only [SubjectCovered, hf.f3]
  · rcases hf.f1 with h | h
    · exact ⟨2012, 20151102, h, by decide, hf.f2, by decide⟩
    · exact ⟨2013, 20151102, h, by decide, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2012
    claimDate := some 20151102
    exclusionOnTime := some true
    exclusionTaxPaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du73068
