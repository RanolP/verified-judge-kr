import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-05-14 선고 2003도5370 (폭력행위등처벌에관한법률위반·출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2004-05-14_2003도5370.md` (sha256 `8e2136863da5324e…`).
문장 대장: `docs/defamation/ledger/2003도5370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do5370

namespace I1

/-!
## 쟁점 2003도5370-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s17] 원문: "피고인에 대하여 같은 죄가 성립하는 것으로 본 원심의 판단은 옳고, 거기에 출판물에의한명예훼손죄의 구성요건에 관한 법리를 오해한 위법이 있다고 할 수 없다."

**미증명** (no_facts): 제보와 조선일보 게재를 말하는 문장은 '게재하도록 하였다면'이라는 가정형이라 인정사실로 받지 않았다. 건넨 상대·매체의 인정사실과 특정·저하 내용·고의·허위 인식 판단이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "추측에 이르게 된 데에 상당한 이유가 있다고 보기도 어렵다" -/
  a1 : ¬ w.beliefReason
  /-- [s22] 원문: "피해자를 비방할 목적이 있다고 인정" -/
  a2 : w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    beliefReason := False
    slanderPurpose := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do5370
