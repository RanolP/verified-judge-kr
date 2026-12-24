import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1989-11-14 선고 88누3987 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_88누3987.md` (sha256 `634d3f2899403f70…`).
문장 대장: `docs/pit101/ledger/88누3987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C88Nu3987

namespace I1

/-!
## 쟁점 88누3987-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s15] 원문: "그 소득금액 범위내에서 과세된 이 사건 과세처분은 적법하다고 판시한 것은 정당"

**미증명** (no_facts): 감정 임대료와 과세한 임대수입의 금액이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s9] 원문: "원고가 주주 및 대표이사로 있는 소외 성모기업주식회사" -/
  f2 : w.taxpayerRepresents = true
  /-- [s9] 원문: "이 사건 토지를 임대함에 있어서" -/
  f3 : w.deal = .provide
  /-- [s9] 원문: "토지임대수입금" -/
  f4 : w.income = .realEstateRent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inl (Or.inl hf.f2)))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    taxpayerRepresents := true
    deal := .provide
    income := .realEstateRent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C88Nu3987
