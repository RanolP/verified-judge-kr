import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2003-11-28 선고 2003도3972 (모욕)

원문: precedent-kr `형사/대법원/대법원_2003-11-28_2003도3972.md` (sha256 `967706c2e246f05d…`).
문장 대장: `docs/defamation/ledger/2003도3972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do3972

namespace I1

/-!
## 쟁점 2003도3972-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "이 사건 공소사실을 무죄로 판단한 결론은 옳은 것으로 수긍이 간다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '사회상규에 위배되지 않는다'는 판단 하나로 닫힌다. 그 판단이 이 쟁점의 다툼이자 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 게시판에 글을 올리게 된" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "모욕적 언사라고 할 것" -/
  a1 : w.insulting
  /-- [s12] 원문: "사회상규에 위배되지 않는다고 봄이 상당하다" -/
  a2 : w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    insulting := True
    socialNormOk := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do3972
