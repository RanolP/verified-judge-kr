import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2002-01-11 선고 2000두1799 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-11_2000두1799.md` (sha256 `46fd9698354c86b5…`).
문장 대장: `docs/pit101/ledger/2000두1799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2000Du1799

namespace I2

/-!
## 쟁점 2000두1799-2 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s19] 원문: "원심의 위와 같은 조치는 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s7] 원문: "이를 임대하여 부동산임대업을 영위해 오면서" -/
  f2 : w.income = .realEstateRent
  /-- [s19] 원문: "77평을 동생 소외인에게" -/
  f3 : w.kin = some .sibling
  /-- [s19] 원문: "임대보증금 20,000,000원 및 월 차임 300,000원에 임대한 것" -/
  f4 : w.deal = .provide
  /-- [s19] 원문: "임대보증금 20,000,000원" -/
  f5 : w.price = 20000000
  /-- [s19] 원문: "216,000,000원이 간주임대료 계산대상이 되는 정상적인 임대보증금" -/
  f6 : w.comparables = [216000000]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "216,000,000원이 간주임대료 계산대상이 되는 정상적인 임대보증금이라고 본 것은 적법" -/
  a1 : w.comparableFit 216000000

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f2], Or.inl ⟨.sibling, hf.f3, trivial⟩, ?_⟩
  simp only [TypeMet, hf.f4]
  exact Or.inr ⟨216000000, .comparable 216000000 (by simp [hf.f6]) ha.a1, by rw [hf.f5]; decide, Or.inl (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    income := .realEstateRent
    kin := some .sibling
    deal := .provide
    price := 20000000
    comparables := [216000000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2000Du1799
