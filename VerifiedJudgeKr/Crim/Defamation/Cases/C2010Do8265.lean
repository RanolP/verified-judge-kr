import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2010-11-11 선고 2010도8265 (형의실효등에관한법률위반·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2010-11-11_2010도8265.md` (sha256 `d8e3cee9bf243900…`).
문장 대장: `docs/defamation/ledger/2010도8265.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do8265

namespace I1

/-!
## 쟁점 2010도8265-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s15] 원문: "피고인이 유포한 사실이 불특정 또는 다수인에게 전파될 가능성이 없다는 이유로 이 사건 명예훼손의 공소사실에 대하여 무죄라고 판단한 것은 정당하고"

**미증명** (no_facts): 누구에게 말했는지(직접 닿은 범위) 적은 구절이 없다. s15의 '전파될 가능성이 없다'만으로는 불특정·다수인에게 직접 말한 경우가 배제되지 않아 목표가 닫히지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "불특정 또는 다수인에게 전파될 가능성이 없다" -/
  a1 : ¬ w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spreadLikely := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2010Do8265
