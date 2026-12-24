import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2011-05-26 선고 2008두9959 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-26_2008두9959.md` (sha256 `28aa8d0a61008942…`).
문장 대장: `docs/cit93/ledger/2008두9959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2008Du9959

namespace I1

/-!
## 쟁점 2008두9959-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s13] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: interest_substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "종합무역상사인 원고" -/
  f1 : w.payerIsKorean = true
  /-- [s12] 원문: "원고가 해외수출자에게 지급한 유산스 이자" -/
  f2 : w.asserted = .interest

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "형식상 중계무역의 외관을 띤 자금차입 거래행위에 불과하다" -/
  a1 : w.loanInSubstance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Source .territorial w := by
  simp only [Source, hf.f2, InterestSource]
  exact ⟨hf.f1, Or.inr ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payerIsKorean := true
    asserted := .interest
    loanInSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2008Du9959
