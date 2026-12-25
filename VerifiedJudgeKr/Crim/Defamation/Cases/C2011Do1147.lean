import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2011-06-10 선고 2011도1147 (정보 통신망 이용 촉진및 정보 보호등에 관한 법률 위반(명예 훼손))

원문: precedent-kr `형사/대법원/대법원_2011-06-10_2011도1147.md` (sha256 `d0b7e5d388d91463…`).
문장 대장: `docs/defamation/ledger/2011도1147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2011Do1147

namespace I1

/-!
## 쟁점 2011도1147-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s48] 원문: "원심판결에 상고이유에서 주장하는 바와 같은 명예훼손죄에 있어서의 비방의 목적에 관한 법리를 오해한 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '거짓'·'허위 인식'·'비방 목적' 판단만으로 닫힌다. 확정된 경력 사실은 규칙에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "위 조문 제2항의" -/
  a1 : ¬ w.falsityProven
  /-- [s34] 원문: "피고인에게 위와 같이 적시된 사실이 허위라는 인식이 있었음을 입증하였다고 보기도 어렵다" -/
  a2 : ¬ w.knewFalse
  /-- [s47] 원문: "공공의 이익에 관한 것으로서" -/
  a3 : w.publicInterest
  /-- [s47] 원문: "피해자를 비방할 목적이 없었다고 봄이 상당하다" -/
  a4 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False
    knewFalse := False
    publicInterest := True
    slanderPurpose := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2011Do1147
