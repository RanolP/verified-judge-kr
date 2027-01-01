import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2013-11-28 선고 2010두7208 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2010두7208.md` (sha256 `c0d672bf5a1c3cc1…`).
문장 대장: `docs/cit93/ledger/2010두7208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2010Du7208

namespace I1

/-!
## 쟁점 2010두7208-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s18] 원문: "원심의 판단에는 구 법인세법 제93조 제10호 (가)목이 규정한"

이 판결이 스스로 세운 법리로 증명함: merger_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제93조 제10호 (가)목이 규정한 주식의 양도로 인한 국내원천소득이 발생하였다고 보아" -/
  f1 : w.asserted = .securities
  /-- [s9] 원문: "내국법인인 토파스여행정보 주식회사가 발행한 주식의 32%" -/
  f2 : w.krShares = true
  /-- [s9] 원문: "내국법인인 토파스여행정보 주식회사가 발행한 주식의 32%" -/
  f3 : ∃ p, w.holdingPct = some p ∧ 32 ≤ p
  /-- [s9] 원문: "이 사건 합병으로 인하여 이 사건 쟁점주식의 소유권이 구 아마데우스에서 원고에게 이전된 사실" -/
  f4 : w.transfer = .merger

theorem holding (w : World) (hf : Findings w) : Source w := by
  obtain ⟨p, hp, h32⟩ := hf.f3
  simp only [Source, hf.f1, SecuritiesSource]
  exact ⟨Or.inl hf.f2, by simp [hf.f4], Or.inr (Or.inr (Or.inr ⟨p, hp, Nat.le_trans (by decide) h32⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .securities
    krShares := true
    holdingPct := some 32
    transfer := .merger }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2010Du7208
