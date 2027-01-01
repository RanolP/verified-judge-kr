import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 2013-01-24 선고 2010두27189 (증여세연대납세의무자지정통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-01-24_2010두27189.md` (sha256 `a953d3eb07255325…`).
문장 대장: `docs/gift44/ledger/2010두27189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C2010Du27189

namespace I1

/-!
## 쟁점 2010두27189-1 — 보정용

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s15] 원문: "구 상증세법 제44조 제1항에 의하여 증여로 추정된다는 사정만으로 이 사건 처분이 적법하다고 판단한 데에는 미성년자의 법정대리인이 한 이해상반행위의 성립 및 그 효력에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: self_dealing, void_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제2조 제4항(현행 제4조의2 참조), 제4조 제4항 제2호, 제44조 제1항" -/
  f1 : w.statute = .inheritanceGiftTaxAct
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제2조 제4항(현행 제4조의2 참조), 제4조 제4항 제2호, 제44조 제1항" -/
  f2 : w.lawBefore = some 9916
  /-- [s12] 원문: "2004. 12. 24. 소외 1 및 소외 2에게 매매를 원인으로 한 소유권이전등기가 경료되었으나" -/
  f3 : w.transferDate = 20041224
  /-- [s14] 원문: "원고의 모 소외 2가 그 지분을 소외 2 자신의 명의로 이전한 행위" -/
  f4 : w.transferee = .linealAscendant
  /-- [s7] 원문: "피고는 2009. 6. 1." -/
  f5 : w.assessDate = 20090601
  /-- [s14] 원문: "특별대리인에 의하여 행하지 아니한 이상" -/
  f6 : w.specialAgent = false
  /-- [s10] 원문: "소외 3이 2002. 9. 27. 이 사건 토지 중 원고의 지분 2/7를 그 명의로 취득하게 된 것은 원고의 모 소외 2가 미성년자인 원고의 법정대리인으로서 한 명의신탁약정에 의한 것임을 알 수 있다" -/
  f7 : w.childShareTrustedOn = some 20020927
  /-- [s14] 원문: "원고의 모 소외 2가 그 지분을 소외 2 자신의 명의로 이전한 행위" -/
  f8 : w.parentTookChildShare = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.wardRatified → ¬ Taxable44 w := by
  intro hr
  exact not_taxable44_of_noTransfer w (noTransfer_of_void w (Or.inr (Or.inr ⟨Or.inr ⟨hf.f8, _, hf.f7, by decide⟩, hf.f6, hr⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    transferDate := 20041224
    transferee := .linealAscendant
    assessDate := 20090601
    childShareTrustedOn := some 20020927
    parentTookChildShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C2010Du27189
