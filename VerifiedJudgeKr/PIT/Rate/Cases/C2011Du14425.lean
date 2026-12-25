import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-10-31 선고 2011두14425 (양도소득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-31_2011두14425.md` (sha256 `c410991e9c621307…`).
원심: 부산고등법원 2011-06-01 선고 2010누3992, precedent-kr `세무/하급심/부산고등법원_2011-06-01_2010누3992.md` (sha256 `96e35b1c4b86b7ad…`).
문장 대장: `docs/pit104/ledger/2011두14425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2011Du14425

namespace I1

/-!
## 쟁점 2011두14425-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s15] 원문: "판결에 영향을 미친 위법이 없다"

**미증명** (no_facts): 처분(경정청구 거부)이 유지한 세율 구분(비사업용 토지)은 원심에서 채웠다. 남은 것은 잡종지인 이 사건 토지가 소유기간 중 시행령 제168조의6의 기간 동안 법 제104조의3 제1항 각 호의 토지에 해당한다(w.itemPeriod)는 구절이다. 원심·대법원이 따로 판단하는 것은 부득이한 사유(시행령 제168조의14 제1항 제1호·제3호)이고, "제외되는 기간 기준을 충족하지 못하였다"는 말은 처분이 적법하다는 결론과 한 덩어리여서 전제로 받지 않았다. ¬ NonBizExcepted w는 부분 증명하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "자연녹지지역 내의 잡종지인 이 사건 토지를 상속한 사실" -/
  f1 : w.asset = .realEstate
  /-- [s12] 원문: "자연녹지지역 내의 잡종지인 이 사건 토지를 상속한 사실" -/
  f2 : w.landUse = .other
  /-- [s12] 원문: "원고가 1997. 3. 29. 남편인 소외 1의 사망에 따라 자연녹지지역 내의 잡종지인 이 사건 토지를 상속한 사실" -/
  f3 : w.acqDate = some 19970329
  /-- [s12] 원문: "원고는 2007. 12. 17. 소외 4 회사 등에게 이 사건 토지를 처분한 사실" -/
  f4 : w.transferDate = some 20071217
  /-- [원심 부산고등법원 2011-06-01 선고 2010누3992 · a12] 원문: "이 사건 토지가 비사업용 토지에 해당된다고 보아 장기보유 특별공제를 배제하고 중과세율을 적용하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f5 : w.applied = .nonBusinessLand

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지에 관하여 이 사건 개발행위허가신청이 불허되었던 기간을 제외한 나머지 기간 동안 그 사용에 사실상 장애가 있었던 것에 불과하다고 보고 시행령 제1호에서 정한 ‘법령에 따라 사용이 금지 또는 제한된 토지’에 해당되지 아니한다고 인정한 원심의 판단" -/
  a1 : ¬ w.useRestricted
  /-- [s12] 원문: "이 사건 개발행위허가신청이 불허된 날부터 그 불허가처분 취소일까지의 기간만이 시행령 제3호 등에 따라 사용이 제한된 기간으로서 비사업용 토지에서 제외되는 기간이며" -/
  a2 : w.otherExcuse
  /-- [s12] 원문: "이를 제외한 나머지 소유기간은 사실상 그 사용이 제한된 것에 불과하여 비사업용 토지에서 제외되는 기간 기준을 충족하지 못하였다고 봄이 상당하다고 판단하였다" -/
  a3 : ¬ w.periodShort

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NonBizExcepted w := by
  exact fun h => ha.a3 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate
    acqDate := some 19970329
    transferDate := some 20071217
    otherExcuse := True
    applied := .nonBusinessLand }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2011Du14425
