import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2013-07-11 선고 2011두7311 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두7311.md` (sha256 `8e6dd447d22a34a5…`).
문장 대장: `docs/cit93/ledger/2011두7311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2011Du7311

namespace I1

/-!
## 쟁점 2011두7311-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s31] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로서"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "(이하 ‘한·벨 조세조약’이라 한다) 제13조 제3항에 의하여" -/
  f1 : w.claimed = some .belgium
  /-- [s16] 원문: "그 배후의 투자자들이 실질적인 귀속자이므로 이 사건 주식 양도소득에 대하여는 한·벨 조세조약이 적용될 수 없다는 이유로, 이 사건 주식 양도소득 중 소외 6 회사의 주주인 소외 2 회사의 투자자로서 우리나라와 조세조약을 체결하지 아니한 케이만군도에 소재하는 유한 파트너십(Limited Partnership)인 소외 10 회사(소외 2 회사에 대한 지분 66.67%를 보유하였다. 이하 ‘소외 10 회사’라 한다)에 귀속된 부분(21.32%)과 소외 6 회사의 주주인 소외 3 회사의 배후 투자자들[소외 3 회사에 대한 지분을 모두 보유한 케이만군도 법인인 소외 11 회사의 투자자들을 말한다] 중 우리나라와 조세조약이 체결되지 아니하거나 조세조약상 주식 양도소득에 대하여 거주지국 과세 규정이 없어 국내세법이 적용되는 케이만군도, 싱가포르 등의 거주자들(이하 ‘AOF 귀속 과세대상 투자자들’이라 한다)에게 귀속된 부분(5.24%, 이하 이 부분 주식 양도소득을 ‘AOF 귀속 과세대상소득’이라 한다)에 대한 원천징수분 법인세 8,883,246,360원[≒ 334,459,577,000원 × 26.56%(= 21.32% + 5.24%) × 10%]을 소외 9 회사의 납세의무를 승계한 원고에게 납세고지하는 이 사건 2007. 3. 6.자 징수처분을 하였다" -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s29] 원문: "그 실질적 주체는 케이만군도의 유한 파트너십으로서 법인인 소외 10 회사" -/
  a2 : w.otherControls
  /-- [s29] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a3 : w.avoidancePurpose
  /-- [s29] 원문: "그 실질적 주체는 케이만군도의 유한 파트너십으로서 법인인 소외 10 회사" -/
  a4 : w.ownerState = some .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w ∧ ProperTaxpayer w := by
  refine ⟨not_shielded_of_states (s := .belgium) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_), ?_⟩
  · simp [ha.a4]
  · simp only [ProperTaxpayer, hf.f3]
    exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .other
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두7311-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s46] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게"

**미증명** (court_undetermined): 대법원은 소외 11 회사가 외국법인인지 먼저 가려야 한다며 파기환송했다. 이 부분 처분의 적법 여부가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "AOF 귀속 과세대상 투자자들로 보아" -/
  f1 : w.taxedAs = .members

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxedAs := .members }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2011Du7311
