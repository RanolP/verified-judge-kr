import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-02-13 선고 2017도16939 (출판물에의한명예훼손·폭력행위등처벌에관한법률위반(공동주거침입)·업무방해)

원문: precedent-kr `형사/대법원/대법원_2020-02-13_2017도16939.md` (sha256 `4acb6b4755dd76fb…`).
문장 대장: `docs/defamation/ledger/2017도16939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do16939

namespace I1

/-!
## 쟁점 2017도16939-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s49] 원문: "원심이 위와 달리 이 사건 각 기사의 내용이 허위의 사실에 해당하고 그 적시된 사실이 허위라는 것을 피고인이 인식하였다고 본 것은 명예훼손의 증명책임에 관한 법리를 오해하거나 논리와 경험법칙을 위반하여 자유심증주의의 한계를 벗어나 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위'·'허위 인식' 판단으로만 닫힌다. 인정된 경위 사실은 규칙에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "허위이고, 나아가 피고인이 그와 같은 사실이 허위임을 인식하였다는 점이 합리적 의심을 할 여지가 없을 정도로 증명되었다고 볼 수 없다" -/
  a1 : ¬ w.falsityProven
  /-- [s26] 원문: "피고인이 적시한 사실은 중요한 부분에 있어서 객관적 사실에 부합하고" -/
  a2 : w.mainPartTrue
  /-- [s26] 원문: "허위라는 점에 대한 인식이 미필적이라도 있었다고 보기 어렵다" -/
  a3 : ¬ w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False
    mainPartTrue := True
    knewFalse := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2017Do16939
