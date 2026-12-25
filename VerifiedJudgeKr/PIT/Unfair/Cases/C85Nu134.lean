import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1985-12-24 선고 85누134 (종합소득세등과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-24_85누134.md` (sha256 `5b496a07c355f2b1…`).
문장 대장: `docs/pit101/ledger/85누134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C85Nu134

namespace I1

/-!
## 쟁점 85누134-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s9] 원문: "조세의 부담을 부당하게 감소시킨 것이 되어"

**미증명** (rule_gap): 1979. 2. 18. 임대, 1980. 6. 30. 보증금 수령 사건이다. 당시 영 제111조에는 무상대부를 부당으로 정의하는 제2항(대통령령 제10665호, 1982. 1. 1. 시행, 부칙 제2조: 시행 후 발생 소득분부터)이 없어 부당성이 따로 요건이다. 부당성을 말하는 문장은 결론([s9])이고, [s8]의 '정당한 이유 없이'를 경제적 합리성 판단 전제로 받을지는 사람이 정한다. 대상 소득과 특수관계는 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령 (1981.12.31. 대통령령 제10665호로 개정되기 전의것) 제111조 제1항" -/
  f1 : w.basis = .art55Pre1982
  /-- [s8] 원문: "공장건설부지로 사용하게 하였음" -/
  f2 : w.deal = .provide
  /-- [s8] 원문: "임대차계약을 체결" -/
  f4 : w.income = .realEstateRent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계에 있는 소외 고려산업주식회사" -/
  a1 : w.relatedFound
  /-- [s9] 원문: "결국 무상으로 임대한 셈" -/
  a2 : w.price = 0

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inr ha.a1))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55Pre1982
    deal := .provide
    price := 0
    income := .realEstateRent
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C85Nu134
