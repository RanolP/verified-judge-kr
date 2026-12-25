import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2018-05-15 선고 2016다227625 (손해배상(실제의 건축물을 축소한 모형에 관한 저작권 침해 사건))

원문: precedent-kr `민사/대법원/대법원_2018-05-15_2016다227625.md` (sha256 `704b5235c06702a7…`).
문장 대장: `docs/copyright/ledger/2016다227625.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Da227625

namespace I1

/-!
## 쟁점 2016다227625-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s27] 원문: "저작재산권을 침해하는 행위에 해당한다고 판단한 것은 정당하고"

**미증명** (rule_gap): 의거관계만이라면 두 전제로 `Reliance w`가 나오지만 쟁점 결론은 침해다. 모형의 창작성("실제 건축물과 구별되는 특징이나 개성")과 실질적 유사성("창작적 표현이 그대로 나타나")은 판단 자체가 결론이라 받지 않았다. [s12]의 법리 요건 뒤 절반이 창작성 정의다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "원고의 광화문(2면 및 4면) 모형에 대한 접근가능성이 인정되고" -/
  a1 : w.accessOpportunity
  /-- [s24] 원문: "원고의 광화문(2면 및 4면) 모형 사이의 유사성도 인정되므로" -/
  a2 : w.similarityShownForReliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accessOpportunity := True
    similarityShownForReliance := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2016Da227625
