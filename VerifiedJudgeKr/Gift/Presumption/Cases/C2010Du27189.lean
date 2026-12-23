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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이는 민법 제921조 제1항의 친권자와 그 자 사이에 이해상반되는 행위라고 할 것이어서" -/
  a1 : w.conflictAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoTransfer w := by
  exact noTransfer_of_void w (Or.inr ⟨ha.a1, hf.f6⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    transferDate := 20041224
    transferee := .linealAscendant
    assessDate := 20090601
    conflictAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C2010Du27189
