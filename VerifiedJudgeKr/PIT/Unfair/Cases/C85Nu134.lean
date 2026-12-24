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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "공장건설부지로 사용하게 하였음" -/
  f2 : w.deal = .provide
  /-- [s8] 원문: "1980.6.30에 이르러 비로소 지급받은 사실" -/
  f3 : w.price = 0
  /-- [s9] 원문: "무상으로 임대" -/
  f4 : w.income = .realEstateRent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계에 있는 소외 고려산업주식회사" -/
  a1 : w.relatedFound

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inr ha.a1)), by simp [TypeMet, hf.f2, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    deal := .provide
    price := 0
    income := .realEstateRent
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C85Nu134
