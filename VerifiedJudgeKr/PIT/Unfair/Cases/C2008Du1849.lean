import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2011-05-13 선고 2008두1849 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두1849.md` (sha256 `90154e9c8c9eb575…`).
문장 대장: `docs/pit101/ledger/2008두1849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2008Du1849

namespace I1

/-!
## 쟁점 2008두1849-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s15] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 시가가 보충적 평가액이라는 판단은 있으나 평가액·거래가액의 금액이 판결문에 없어 저가 요건을 사실에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제101조" -/
  f1 : w.basis = .art101
  /-- [s13] 원문: "이 사건 비상장주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s22] 원문: "원고 1에게 이 사건 비상장주식을" -/
  f3 : w.deal = .sale
  /-- [s22] 원문: "그의 형인 원고 1에게" -/
  f4 : w.kin = some .sibling
  /-- [s22] 원문: "양도소득세" -/
  f5 : w.income = .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inl ⟨.sibling, hf.f4, trivial⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    asset := .unlistedShare
    deal := .sale
    kin := some .sibling
    income := .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2008Du1849
