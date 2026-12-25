import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-03-25 선고 2016도14995 (특수공무집행방해치상ㆍ특수공무집행방해ㆍ특수공용물건손상ㆍ일반교통방해ㆍ집회및시위에관한법률위반ㆍ명예훼손)

원문: precedent-kr `형사/대법원/대법원_2021-03-25_2016도14995.md` (sha256 `4a7eaf5dd28f9c5a…`).
문장 대장: `docs/defamation/ledger/2016도14995.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do14995

namespace I1

/-!
## 쟁점 2016도14995-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s57] 원문: "이러한 판단에는 형법 제307조 제2항에서 정한 명예훼손죄의 사실 적시, 전면적 공적 인물에 대한 명예훼손죄의 위법성 판단에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '사실 적시' 판단으로만 닫힌다. 공직자에 대한 '현저히 상당성을 잃은 공격' 법리에 해당하는 규칙도 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "구체적인 사실을 적시하였다고 단정하기 어렵고" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do14995
