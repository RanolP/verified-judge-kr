import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2003-05-13 선고 2002도7420 (무고·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2003-05-13_2002도7420.md` (sha256 `0a7db3bb610fa68d…`).
문장 대장: `docs/defamation/ledger/2002도7420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2002Do7420

namespace I1

/-!
## 쟁점 2002도7420-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s15] 원문: "명예훼손죄에 있어서 사실의 적시에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다고 할 것이다."

**미증명** (no_facts): 사실 적시 해당성만 판단해 파기환송했다. 다른 요건(특정, 저하 내용, 고의, 허위, 허위 인식)과 공연성에 관한 법원의 인정 구절이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이는 명예훼손죄에 있어서의 사실의 적시에 해당한다고 할 것" -/
  a1 : w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2002Do7420
