import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2016-03-10 선고 2011두26046 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-03-10_2011두26046.md` (sha256 `068fc197604c29e3…`).
문장 대장: `docs/nts14/ledger/2011두26046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2011Du26046

namespace I1

/-!
## 쟁점 2011두26046-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s13] 원문: "증가된 경우에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: oligopoly_real
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "주주명부에는 대표이사인 원고 1이 30,000주(50%), 원고 2가 27,000주(45%)" -/
  f1 : w.familyRegisteredPct = some 95
  /-- [s9] 원문: "소외 1이 3,000주(5%" -/
  f2 : w.nomineeTitledPct = some 5
  /-- [s13] 원문: "다시 ○○건설 주식을 취득하여 과점주주가 된 때의 주식 소유 비율은 모두 100%" -/
  f3 : w.reacquiredPct = some 100
  /-- [s9] 원문: "○○건설 설립 당시인 2004. 1. 6." -/
  f4 : w.earlierDate = some 20040106
  /-- [s9] 원문: "2007. 3. 30.경 그 전부를 다시 원고 1에게 양도한" -/
  f5 : w.date = some 20070330

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식에 관한 권리를 실질적으로 행사하는 지위에 있었던 것은 원고 1이라 할 것이므로" -/
  a1 : w.behindControls

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoOligopolyIncrease w := by
  exact ⟨ha.a1, 95, 5, 100, 20040106, 20070330, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    familyRegisteredPct := some 95,
    nomineeTitledPct := some 5,
    reacquiredPct := some 100,
    earlierDate := some 20040106,
    date := some 20070330,
    behindControls := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2011Du26046
