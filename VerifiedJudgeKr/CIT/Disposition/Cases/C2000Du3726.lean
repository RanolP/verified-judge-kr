import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2002-01-11 선고 2000두3726 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-11_2000두3726.md` (sha256 `9fa35262e2b70612…`).
문장 대장: `docs/cit67/ledger/2000두3726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2000Du3726

namespace I1

/-!
## 쟁점 2000두3726-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s9] 원문: "그 매출누락액은 벌써 사외로 유출되어 소외인에게 귀속된 것으로 보아야 할 것이고"

이 판결이 스스로 세운 법리로 증명함: insider_credit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "법인의 수익과는 무관한 소외인으로부터의 가수금으로 계상하였으니" -/
  f1 : w.booking = some .insiderCredit
  /-- [s9] 원문: "1994 사업연도 이전부터 대표이사 소외인과 가수금 거래를 하여" -/
  f2 : w.creditFrom = some .registeredRep

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이를 장차 반제할 채무를 부담하는 것으로서" -/
  a1 : ¬ w.nominalDebt
  /-- [s9] 원문: "이 사건 원천징수 갑종근로소득세 납부의무에 아무런 영향을 미칠 수 없는 것이라 할 것이다" -/
  a2 : ¬ w.retained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Outflowed w ∧ CreditAttributed w := by
  exact ⟨Or.inl ⟨Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩)))), ha.a2⟩, hf.f1, ha.a1, ha.a2, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .insiderCredit
    creditFrom := some .registeredRep }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2000Du3726
