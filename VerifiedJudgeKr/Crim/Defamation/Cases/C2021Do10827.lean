import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-02-11 선고 2021도10827 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2022-02-11_2021도10827.md` (sha256 `208ec191fdeb3602…`).
문장 대장: `docs/defamation/ledger/2021도10827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2021Do10827

namespace I1

/-!
## 쟁점 2021도10827-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s39] 원문: "이러한 원심의 판단에는 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 형법 제310조의 위법성 조각사유에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조(진실·공익) 판단만으로 닫힌다. 종원들 앞 발언 사실은 위법성 조각 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "주요부분에 있어 객관적 사실과 합치되는 것으로 볼 수 있다" -/
  a1 : w.mainPartTrue
  /-- [s35] 원문: "종친회 구성원들 전체의 관심과 이익에 관한 사항으로서 공익성이 인정된다" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2021Do10827
