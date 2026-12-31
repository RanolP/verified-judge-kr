import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1997-03-28 선고 95누7406 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-28_95누7406.md` (sha256 `dee51eb764988c23…`).
문장 대장: `docs/pit101/ledger/95누7406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C95Nu7406

namespace I2

/-!
## 쟁점 95누7406-2 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s14] 원문: "조세의 부담을 부당하게 감소시킨 것이라 할 것"

**미증명** (circular): 이 쟁점에서 다툰 것은 지연손해금 면제에 정당한 이유가 있는지, 곧 합리적인 경제인의 거래인지다(s14). 그 판단(a1)이 바로 결론 문장이라 전제로 받으면 규칙이 더하는 것이 없다. 다투지 않은 요건(기타소득에 해당함, 특수관계, 시행령의 무상 제공 유형)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s10] 원문: "자신과 그 가족이 모든 주식을 소유하고 있는 소외 회사" -/
  f2 : w.taxpayerHolds = true
  /-- [s10] 원문: "자신과 그 가족이 모든 주식을 소유" -/
  f3 : w.groupBp = some 10000
  /-- [s10] 원문: "변제기 후의 이자를 받지 않기로 다시 약정" -/
  f4 : w.income = .agreedRateAfterMaturity
  /-- [s10] 원문: "변제기 후의 이자를 받지 않기로" -/
  f5 : w.deal = .provide
  /-- [s10] 원문: "이자를 받지 않기로" -/
  f6 : w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "합리적인 경제인이 취할 정상적인 거래로 볼 수 없어" -/
  a1 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : IncomeCovered w ∧ Related w ∧ TypeMet w := by
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inl (Or.inr ⟨hf.f2, ?_⟩))), by simp [TypeMet, hf.f1, hf.f5, hf.f6]⟩
  rw [hf.f3]
  exact Or.inl (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    taxpayerHolds := true
    groupBp := some 10000
    income := .agreedRateAfterMaturity
    deal := .provide
    price := 0
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C95Nu7406
