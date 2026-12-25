import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-10-23 선고 2008도6999 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2008-10-23_2008도6999.md` (sha256 `8cdcf8051a749fad…`).
문장 대장: `docs/defamation/ledger/2008도6999.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do6999

namespace I1

/-!
## 쟁점 2008도6999-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s7] 원문: "유죄로 인정한 조치는 수긍이 가고"

**미증명** (no_facts): 게시 매체·공개 범위·적시 사실·특정을 말하는 구절이 이 판결문에 없다(원심 범죄사실을 인용만 한다).
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "피해자를 비방할 목적과 명예훼손의 범의가 있다" -/
  a1 : w.slanderPurpose
  /-- [s7] 원문: "피해자를 비방할 목적과 명예훼손의 범의가 있다" -/
  a2 : w.intent
  /-- [s16] 원문: "행위의 목적이나 수단이 정당하다고 할 수 없다" -/
  a3 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    slanderPurpose := True
    intent := True
    socialNormOk := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do6999
