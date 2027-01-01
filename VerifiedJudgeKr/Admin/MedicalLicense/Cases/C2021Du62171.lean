import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2022-06-30 선고 2021두62171 (의사면허취소처분취소[의료법위반죄로 금고 이상의 형의 집행유예를 선고받은 자가 유예기간이 경과한 이후에 면허취소처분이 이루어졌음을 이유로 그 처분의 취소를 구하는 사건])

원문: precedent-kr `일반행정/대법원/대법원_2022-06-30_2021두62171.md` (sha256 `c3723822f93f8aec…`).
원심: 서울고등법원 2021-12-10 선고 2021누47136, precedent-kr `일반행정/하급심/서울고등법원_2021-12-10_2021누47136.md` (sha256 `f98fdd971016f488…`).
문장 대장: `docs/med66/ledger/2021두62171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2021Du62171

namespace I1

/-!
## 쟁점 2021두62171-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s30] 원문: "원심의 판단에 의료법 제65조 제1항 단서 제1호의 해석에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: occurred_once, suspended_sentence
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a15] 원문: "피고는 2020. 7. 28. 원고에 대하여"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f1 : w.dispDate = some 20200728
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "위 판결이 2016. 5. 12. 그대로 확정되었다"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f2 : w.sentenceFinal = some 20160512
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "인천지방법원에서 의료법위반죄로"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f3 : w.medLawCrime = some true
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "징역 6월에 집행유예 2년을 선고받았고"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f4 : w.sentence = some .suspended

theorem holding (w : World) (hf : Findings w) : MustRevoke w := by
  exact mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200728
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021두62171-2 — 보정용

법원의 결론: 재량권을 일탈·남용하지 않았다
[s33] 원문: "원심의 판단에 재량권 일탈·남용, 실효의 원칙에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 기속행위여서 재량이 없다는 데까지 증명했다. 나머지인 실효의 원칙은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a15] 원문: "피고는 2020. 7. 28. 원고에 대하여"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f1 : w.dispDate = some 20200728
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "위 판결이 2016. 5. 12. 그대로 확정되었다"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f2 : w.sentenceFinal = some 20160512
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "인천지방법원에서 의료법위반죄로"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f3 : w.medLawCrime = some true
  /-- [원심 서울고등법원 2021-12-10 선고 2021누47136 · a13] 원문: "징역 6월에 집행유예 2년을 선고받았고"
  상급심에서 파기·배척되지 않음: 처분일·확정일·죄명·형은 상고이유로 다투어지지 않았고, 대법원이 같은 사실을 원심 인정사실로 적었다(s28). -/
  f4 : w.sentence = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MustRevoke w ∧ NoDiscretion w := by
  have h : MustRevoke w := mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)
  exact ⟨h, Or.inl h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200728
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021두62171-3 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s11] 원문: "이러한 원심의 판단에 행정절차법 제14조 제4항의 요건에 관한 법리를 오해하거나 심리를 다하지 아니하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 행정절차법의 송달·사전통지는 규칙이 다루지 않는다. 옮길 원자 사실도 없다.
-/

end I3

end VJK.Admin.MedicalLicense.Cases.C2021Du62171
