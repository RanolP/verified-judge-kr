import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-07-28 선고 2020도8421 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2022-07-28_2020도8421.md` (sha256 `b3e749d724130741…`).
문장 대장: `docs/defamation/ledger/2020도8421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do8421

namespace I1

/-!
## 쟁점 2020도8421-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진·절차 위법 등으로 파기환송)
[s36] 원문: "원심판결에는 형법 제310조의 위법성 조각사유에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

**미증명** (court_undetermined): 전단지 내용이 진실인지 더 심리하라며 파기환송했다(공익성도 '진실이라면'의 조건부). 유·무죄 결론을 내지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "공공의 이익을 위한 것으로 볼 여지가 있으므로" -/
  a1 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2020Do8421
