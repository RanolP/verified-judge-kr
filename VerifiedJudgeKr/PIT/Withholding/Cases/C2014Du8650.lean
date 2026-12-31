import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2016-12-01 선고 2014두8650 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-01_2014두8650.md` (sha256 `8f0a20bd2624cc1d…`).
원심: 서울고등법원 2014-05-15 선고 2013누28765, precedent-kr `세무/하급심/서울고등법원_2014-05-15_2013누28765.md` (sha256 `6fe7e2ed6ba49fe7…`).
제1심: 서울행정법원 2013-08-27 선고 2010구합39120, precedent-kr `세무/하급심/서울행정법원_2013-08-27_2010구합39120.md` (sha256 `32df96b3022c0519…`).
문장 대장: `docs/pit127/ledger/2014두8650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2014Du8650

namespace I1

/-!
## 쟁점 2014두8650-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s17] 원문: "국세징수권의 소멸시효 중단에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 적부심 심리기간이 정지사유인지, 과세예고통지가 중단사유나 민법상 최고인지다. 최고 해당 여부는 다툼이 된 성격 판단이라 전제로 받지 않았다. 정지·중단사유가 열거에 없다는 부분은 사유 목록을 그대로 옮기는 것에 그쳐 규칙을 두지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2014두8650-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s35] 원문: "지급명세서 제출의무의 예외사유에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: issuer_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b16] 원문: "이 사건 외국 법인은 2004. 12. 15. 기업공개에 의한 구주매각방식을 통하여 국내 기관투자자에게 원고의 주식 1,963,919주를"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(b22 다툼 없는 사실 등)를 원심이 그대로 인용했고(a15), 상고이유는 시행령 조항의 효력과 제출의무의 예외사유만 다투었으며 대법원은 상고를 모두 기각했다(s5, s27, s35). -/
  f1 : w.listedOldSharesSold = true
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b16] 원문: "이 사건 외국 법인은 2004. 12. 15. 기업공개에 의한 구주매각방식을 통하여"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(b22 다툼 없는 사실 등)를 원심이 그대로 인용했고(a15), 상고이유는 시행령 조항의 효력과 제출의무의 예외사유만 다투었으며 대법원은 상고를 모두 기각했다(s5, s27, s35). -/
  f2 : w.stockSoldOn = some 20041215
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b16] 원문: "이 사건 외국 법인은 2004. 12. 15. 기업공개에 의한 구주매각방식을 통하여 국내 기관투자자에게 원고의 주식 1,963,919주를"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(b22 다툼 없는 사실 등)를 원심이 그대로 인용했고(a15), 상고이유는 시행령 조항의 효력과 제출의무의 예외사유만 다투었으며 대법원은 상고를 모두 기각했다(s5, s27, s35). 실질귀속자로 본 CVC 아시아 등도 외국의 단체다(b11). -/
  f3 : w.sellerIsForeignCorp = true
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b13] 원문: "국내 법인인 원고의 주식을"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(b22 다툼 없는 사실 등)를 원심이 그대로 인용했고(a15), 상고이유는 시행령 조항의 효력과 제출의무의 예외사유만 다투었으며 대법원은 상고를 모두 기각했다(s5, s27, s35). -/
  f4 : w.isIssuer = true
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b53] 원문: "관련 조세조약에 따라 위 양도소득에 대하여 법인세가 과세되지 않거나 면제되는 부분이 있으나"
  상급심에서 파기·배척되지 않음: 과세관청이 41.8%를 비과세·면제로 처리한 사실은 대법원도 그대로 적었다(s34). 다툰 것은 신청 없이도 제출의무가 면제되는지다. -/
  f5 : w.exemptBasis = some .treaty
  /-- [원심 서울고등법원 2014-05-15 선고 2013누28765 · a38] 원문: "원고가 법인세법 제98조의4가 정한 바에 따라 과세관청에 대하여 이 사건 유가증권 양도소득에 대하여 비과세 또는 면제에 관한 신청을 한 바 없음"
  상급심이 수긍함: [s34] "구 법인세법 제98조의4에 의한 비과세 또는 면제신청(제6호)’이 없었던 점" -/
  f6 : w.treatyExemptionApplied = some false
  /-- [제1심 서울행정법원 2013-08-27 선고 2010구합39120 · b48] 원문: "원고가 이 사건 유가증권 양도소득에 대한 지급명세서를 제출하지 아니한 것"
  상급심에서 파기·배척되지 않음: 제1심의 처분 경위(b22 다툼 없는 사실 등)를 원심이 그대로 인용했고(a15), 상고이유는 시행령 조항의 효력과 제출의무의 예외사유만 다투었으며 대법원은 상고를 모두 기각했다(s5, s27, s35). -/
  f7 : w.statementFiled = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2014-05-15 선고 2013누28765 · a38] 원문: "위 양도소득에 관하여는 시행령이 정한 지급명세서 제출의무가 면제되는 예외사유가 존재한다고 보이지 않는 점"
  상급심이 수긍함: [s35] "원심의 이러한 판단은 정당하고" -/
  a1 : ¬ w.otherStatementException

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : StatementPenalty w := by
  refine ⟨⟨⟨hf.f4, hf.f1, hf.f3⟩, ⟨_, hf.f2, by decide⟩, ?_⟩, hf.f7⟩
  rintro (h | h | h)
  · rw [hf.f5] at h; cases h
  · rw [hf.f6] at h; cases h
  · exact ha.a1 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    listedOldSharesSold := true
    stockSoldOn := some 20041215
    sellerIsForeignCorp := true
    isIssuer := true
    exemptBasis := some .treaty
    treatyExemptionApplied := some false
    statementFiled := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2014Du8650
