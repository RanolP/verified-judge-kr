import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2018-02-28 선고 2015두2710 (소득금액변동통지취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2015두2710.md` (sha256 `e40108e43d718b88…`).
문장 대장: `docs/cit93/ledger/2015두2710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du2710

namespace I1

/-!
## 쟁점 2015두2710-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s24] 원문: "원심의 판단에는 과소자본세제의 적용효과"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 금액을 ‘배당’으로 소득처분하면서" -/
  f1 : w.asserted = .dividend
  /-- [s30] 원문: "원고 본점으로부터 차입한 금원이 원고 본점의 출자지분의 6배를 초과한 사실" -/
  f2 : w.excessShareholderDebtInterest = true

theorem holding (w : World) (hf : Findings w) : Source .territorial w := by
  simp only [Source, hf.f1, DividendSource]
  exact Or.inr hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    excessShareholderDebtInterest := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2015Du2710
