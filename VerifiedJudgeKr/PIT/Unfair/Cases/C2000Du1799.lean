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

**미증명** (rule_gap): 다툼은 정상 임대보증금(216,000,000원)의 산정, 곧 월 차임을 월 2%로 역환산한 방식이다. 그 금액을 전제로 받으면 다툰 판단을 받는 것이 되고, 역환산 방식의 적법 요건은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f2], Or.inl ⟨.sibling, hf.f3, trivial⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    income := .realEstateRent
    kin := some .sibling
    deal := .provide
    price := 20000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2000Du1799
