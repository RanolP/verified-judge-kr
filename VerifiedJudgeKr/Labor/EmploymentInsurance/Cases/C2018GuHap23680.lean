import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대구지방법원 2019-04-17 선고 2018구합23680 (실업급여지급제한·반환명령결정처분취소청구)

원문: precedent-kr `일반행정/하급심/대구지방법원_2019-04-17_2018구합23680.md` (sha256 `99f8097a78159290…`).
문장 대장: `docs/empins70/ledger/2018구합23680.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2018GuHap23680

namespace I1

/-!
## 쟁점 2018구합23680-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s28] 원문: "이에 근거한 이 사건 처분은 적법하다 할 것이다"

**미증명** (no_facts): 속인 행위(act)에 관한 인정사실이 없다. 다툰 점은 대리 신고가 거짓이나 그 밖의 부정한 방법인지인데, 법원은 본인이 직접 신고하지 않아 절차적 요건을 갖추지 못했다는 것(s27)에서 곧바로 부정한 방법이라고 했다(s28). 신고서에 사실과 다르게 적은 것이 있다거나 대리 신고를 알리지 않았다는 구절은 없다. 명의로 제출했다는 구절(s10)을 거짓 기재로 옮기면 다툰 점의 답을 정하면서 구절보다 더 말하게 된다. 자격 없음과 상대방, 반환 범위까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 신고로 수령한 구직급여" -/
  f1 : w.program = .jobseek
  /-- [s12] 원문: "구직급여 1,124,920원의 지급제한 및 반환명령" -/
  f2 : w.measure = .refundFraud
  /-- [s9] 원문: "피고로부터 실업인정을 받고 합계 3,173,900원의 구직급여를 지급받았다" -/
  f3 : w.recipient = some .self
  /-- [s10] 원문: "대한민국에 있던 원고의 형이 원고의 요청에 따라 원고의 공인인증서를 이용하여 인터넷을 통해 원고 명의로 신고서를 작성·제출" -/
  f4 : w.reqFact = some .proxyReport
  /-- [s12] 원문: "구직급여 1,124,920원의 지급제한 및 반환명령" -/
  f5 : w.ordered = some 1124920
  /-- [s9] 원문: "합계 3,173,900원의 구직급여를 지급받았다" -/
  f6 : w.grossPaid = some 3173900

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Unqualified w ∧ RefundWithin w := by
  refine ⟨by simp [Addressee, hf.f3], by simp [Unqualified, hf.f4, hf.f1], 1124920, 3173900, hf.f5, ?_, by decide⟩
  simp only [RefundCap, hf.f1]
  exact hf.f6

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .jobseek
    recipient := some .self
    reqFact := some .proxyReport
    ordered := some 1124920
    grossPaid := some 3173900 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2018GuHap23680
