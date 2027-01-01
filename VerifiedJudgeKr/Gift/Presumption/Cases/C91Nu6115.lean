import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1992-03-27 선고 91누6115 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-27_91누6115.md` (sha256 `ddcea9ae2ebcd413…`).
문장 대장: `docs/gift44/ledger/91누6115.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C91Nu6115

namespace I1

/-!
## 쟁점 91누6115-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정된다(추정 요건을 갖췄다)
[s25] 원문: "이 사건 건물의 원고들 지분은 다른 특별한 사정이 없는 이상 원고들에게 증여된 것으로 봄이 상당하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fund_presumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s7] 원문: "피고가 1988.7.16. 원고들 명의의 위 각 5분의 1지분이 위 소외 1로부터 원고들에게 증여된 것으로 보고 이 사건 증여세 등의 부과처분을 한 사실을 다툼이 없는 사실로 확정" -/
  f2 : w.assessDate = 19880716
  /-- [s9] 원문: "원고들 모두 일정한 직업이나 수입이 없었던 것으로 인정되는" -/
  f3 : w.regularJob = some false
  /-- [s9] 원문: "원고들 모두 일정한 직업이나 수입이 없었던 것으로 인정되는" -/
  f4 : w.hasIncome = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들의 부친인 위 소외 1은 부동산을 다수 보유하고 있어 재력이 있는 자인 사실을 알 수 있는 바" -/
  a2 : w.donorWealth
  /-- [s25] 원문: "원심이 이 사건 건물의 신축금원으로 원고들이 조달하였다고 인정한 금원들은 이 사건 건물의 임대보증금을 제외하고는 어느 것이나 이를 인정하기 어려운 것들이라고 할 것이므로" -/
  a3 : ¬ w.sourceExplained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FundPresumed w := by
  exact ⟨Or.inl ⟨hf.f3, Or.inl hf.f4⟩, ha.a3, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    assessDate := 19880716
    regularJob := some false
    hasIncome := some false
    donorWealth := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C91Nu6115
