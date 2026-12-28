import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2001-07-24 선고 2001다3122 (어음금)

원문: precedent-kr `민사/대법원/대법원_2001-07-24_2001다3122.md` (sha256 `53be82c2babd9864…`).
문장 대장: `docs/rehab152/ledger/2001다3122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2001Da3122

namespace I1

/-!
## 쟁점 2001다3122-1 — 검증용(사후 검증)

법원의 결론: 인가결정으로 실권(면책)되었다
[s9] 원문: "정리채권의 신고기간 내에 정리채권신고를 하지 아니하고 정리계획의 인가결정이 됨으로써 정리채권인 약속어음금 채권이 실권되고"

**미증명** (no_facts): 법원이 말한 것은 신고기간 안에 신고하지 않았다는 것뿐이다. 심리를 위한 관계인집회가 끝날 때까지(또는 인가 전까지) 추후 보완신고도 없었다는 구절이 없어 신고 없음(NotFiled)이 나오지 않는다. 공익채권이 아니라는 구절도 없다. 이 판결이 주로 다툰 것은 실권 여부가 아니라 면책의 뜻(채무는 남고 이행을 강제할 수 없음)과 사고신고담보금이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "회사정리법 제241조 소정의 면책의 의미" -/
  f1 : w.act = .cra
  /-- [s9] 원문: "정리채권의 신고기간 내에 정리채권신고를 하지 아니하고" -/
  f2 : w.filedInPeriod = some false
  /-- [s9] 원문: "정리계획의 인가결정이 됨으로써" -/
  f3 : w.confirmed = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "정리채권인 약속어음금 채권" -/
  a1 : Rehab118 w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    filedInPeriod := some false
    confirmed := some true
    cause := some .contract
    causeBefore := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Rehab118, CauseBefore]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2001Da3122
