import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2002-12-10 선고 2001도7095 (공갈미수·출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2002-12-10_2001도7095.md` (sha256 `c3596bc08603d8d8…`).
문장 대장: `docs/defamation/ledger/2001도7095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2001Do7095

namespace I1

/-!
## 쟁점 2001도7095-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s12] 원문: "피고인에 대한 이 사건 출판물에 의한 명예훼손의 점에 관한 범죄사실을 유죄로 인정한 원심 판단은 수긍이 가고"

**미증명** (no_facts): 출판물의 종류·배포 범위를 적은 인정사실과 특정·사실 적시·저하 내용·고의·허위 인식 판단이 판결문에 없다(허위·비방 목적·제20조 판단만 있다).
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "적시한 사실이 허위라는 점" -/
  a1 : w.falsityProven
  /-- [s12] 원문: "피해자를 비방할 목적이 있었다는 점이 넉넉히 인정" -/
  a2 : w.slanderPurpose
  /-- [s13] 원문: "정당행위에 해당한다고 볼 수도 없을 것" -/
  a3 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := True
    slanderPurpose := True
    socialNormOk := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2001Do7095
