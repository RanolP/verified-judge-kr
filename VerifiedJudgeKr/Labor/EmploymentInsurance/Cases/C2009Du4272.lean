import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2009-06-11 선고 2009두4272 (신규고용촉진장려금등반환및추가징수처분취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2009-06-11_2009두4272.md` (sha256 `8dda69c07645d83f…`).
원심: 부산고등법원 2009-01-09 선고 2008누2897, precedent-kr `일반행정/하급심/부산고등법원_2009-01-09_2008누2897.md` (sha256 `5bcff86901a14c61…`).
문장 대장: `docs/empins70/ledger/2009두4272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2009Du4272

namespace I1

/-!
## 쟁점 2009두4272-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s9] 원문: "고용안정·직업능력개발 사업의 지원을 받은 자에 해당한다고 볼 수밖에 없다 하겠으니, 이에 부합하는 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fraud_def, lent_name
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 부산고등법원 2009-01-09 선고 2008누2897 · a34] 원문: "2005년도 3, 4월분 장려금 39,135,020원의 반환을 명함과 아울러"
  상급심에서 파기·배척되지 않음: 처분의 내용이다. 원심이 다툼 없는 사실로 적었고, 상고심은 원고가 '지원을 받은 자'인지 등 반환요건의 법리만 판단해 상고를 기각했다. -/
  f1 : w.measure = .refundFraud
  /-- [s9] 원문: "원고는 단순한 사업자등록 명의의 대여에서 더 나아가 스스로 피고에 대하여 자신이 ○○교향악단의 사업주임과 아울러 자신의 계좌로 신규고용촉진 장려금을 지급하여 줄 뜻을 밝힘으로써 결과적으로 자신의 계좌를 통하여 그 장려금의 부정수급을 가능하게 하였다" -/
  f2 : w.recipient = some .lentName
  /-- [원심 부산고등법원 2009-01-09 선고 2008누2897 · a121] 원문: "신청 당시 그 지급대상이 아니거나 실제로 근로한 사실이 없어서"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 적었고, 상고심은 원고가 '지원을 받은 자'인지 등 반환요건의 법리만 판단해 상고를 기각했다. -/
  f3 : w.reqFact = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 부산고등법원 2009-01-09 선고 2008누2897 · a121] 원문: "모두 수급자격이 없었던 사실은 당사자 사이에 다툼이 없으므로"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 적었고, 상고심은 원고가 '지원을 받은 자'인지 등 반환요건의 법리만 판단해 상고를 기각했다. -/
  a1 : ¬ w.eligible
  /-- [원심 부산고등법원 2009-01-09 선고 2008누2897 · a149] 원문: "지급대상자들이 수급자격이 없는 등 그 신청이 부정한 방법에 의한 것임을 전혀 확인한 바 없고"
  상급심에서 파기·배척되지 않음: 원고는 부정한 신청이 있었다는 점이 아니라 자신이 책임질 사람인지를 다투었다(a121이 쟁점을 그렇게 한정). 상고심도 그 판단을 정당하다고 했다. -/
  a2 : Deceptive w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Fraud w := by
  refine ⟨?_, ?_, ha.a2⟩
  · simp [Addressee, hf.f2]
  · simpa [Unqualified, hf.f3] using ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .refundFraud
    recipient := some .lentName
    reqFact := some .other
    act := some .falseEntry }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Deceptive]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2009Du4272
