import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-07-10 선고 2007도9885 (명예훼손·폭력행위등처벌에관한법률위반(집단·흉기등퇴거불응)[인정된죄명:폭력행위등처벌에관한법률위반(공동퇴거불응)])

원문: precedent-kr `형사/대법원/대법원_2008-07-10_2007도9885.md` (sha256 `e3e5c3ff0f0fcdde…`).
문장 대장: `docs/defamation/ledger/2007도9885.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do9885

namespace I1

/-!
## 쟁점 2007도9885-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s18] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 제310조 조각에 필요한 진실성(중요 부분 진실 또는 상당한 이유)을 말하는 구절이 판결문에 없다(다툼 없음으로 보인다).
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "주요 동기 내지 목적은 공공의 이익에 관한 것" -/
  a1 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do9885
