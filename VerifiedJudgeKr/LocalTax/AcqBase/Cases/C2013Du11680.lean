import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2013-10-24 선고 2013두11680 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2013두11680.md` (sha256 `8c6c89feaecafb87…`).
문장 대장: `docs/acq10/ledger/2013두11680.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2013Du11680

namespace I1

/-!
## 쟁점 2013두11680-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s34] 원문: "이러한 원심판단에는 구 지방세법 제111조 제5항 제3호 소정의 ‘판결문·법인장부 중 대통령령이 정하는 것에 의하여 취득가격이 입증되는 취득’에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: proven_actual, simple_exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2008. 12. 31. 법률 제9302호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 9302
  /-- [m1] 원문: "구 지방세법 시행령(2008. 12. 31. 대통령령 제21217호로 개정되기 전의 것) 제82조의2 제1항 제1호" -/
  f2 : w.decreeBefore = some 21217
  /-- [s21] 원문: "이 사건 각 부동산의 취득가격이 판결문에 의하여 앞서 본 동시이행으로 지급하여야 할 2,223,134,087원으로 입증되었다고 보아 이를 과세표준으로 삼아 원고에게 취득세 등을 부과하는 이 사건 처분을 하였다" -/
  f3 : w.basis = some .actual ∧ w.basisAmount = some 2223134087
  /-- [s28] 원문: "원고와 소외 회사가 이 사건 대지지분이나 이 사건 각 부동산에 대한 시가감정 등을 하지 아니한 채 이 사건 대지지분과 교환대상 목적물의 가액 차이를 반영하여 투입된 공사원가 및 추가 평수 정산금을 지급하는 정산절차만을 거친 이상" -/
  f4 : w.exchangeAppraised = some false
  /-- [s20] 원문: "그 시가표준액 1,193,293,017원을 과세표준으로 하여 취득세 등을 신고·납부하였다" -/
  f5 : w.filed = some true ∧ w.reportedAmt = some 1193293017 ∧ w.standardAmt = some 1193293017

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "이 사건 지분참여약정은 원고가 보유한 이 사건 대지지분과 소외 회사가 보유한 이 사건 각 부동산을 교환하되 원고가 소외 회사에게 그 차액에 해당하는 정산금을 지급하기로 하는 교환계약에 해당한다고 봄이 상당하다" -/
  a1 : w.cause = some .exchange
  /-- [s31] 원문: "원고의 이 사건 각 부동산 취득을 ‘판결문에 의하여 취득가격이 입증되는 취득’이라고 할 수 없다" -/
  a2 : ¬ w.judgmentProves

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBaseBarred w := by
  refine ⟨?_, hf.f3.1, Or.inr (Or.inr (Or.inl ⟨ha.a1, hf.f4⟩))⟩
  simp [OldRegime, lawOff, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9302
    decreeBefore := some 21217
    basis := some .actual
    basisAmount := some 2223134087
    exchangeAppraised := some false
    filed := some true
    reportedAmt := some 1193293017
    standardAmt := some 1193293017
    cause := some .exchange }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2013Du11680
