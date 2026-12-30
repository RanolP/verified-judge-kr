import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2023-04-27 선고 2021다227476 (구상금)

원문: precedent-kr `민사/대법원/대법원_2023-04-27_2021다227476.md` (sha256 `8f399d6104d3d6e7…`).
문장 대장: `docs/rehab152/ledger/2021다227476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2021Da227476

namespace I1

/-!
## 쟁점 2021다227476-1 — 검증용(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다
[s33] 원문: "재산권을 침해하는 정도에 이르지는 아니하였다고 볼 여지가 많다"

**미증명** (court_undetermined): 법원은 특별한 사정이 없는 한 실권된다고 하고(s32), 실권이 재산권을 침해하는 정도에 이르지 않았다고 볼 여지가 많다고만 한 뒤 필요한 심리를 다하지 않았다고 파기환송하였다. 실권의 예외가 없다는 최종 결론은 내지 않았다. 실권의 본문 요건은 부분 증명했다. 신고를 기대할 수 없었는지(noExpect)는 이 사건의 유일한 다툼이라 전제로 받으면 순환이다. 절차를 알지 못했는지와 관리인이 채권을 알았는지(DueProcess)를 부정하는 구절도, 공익채권이 아니라는 구절도 없어 규칙의 Forfeited 전체는 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 아파트에서 하자가 발생하였다는 사실은 이 사건 구상금 채권의" -/
  f1 : w.cause = some .other
  /-- [s37] 원문: "이 사건 회생절차개시 당시에는 사용승인 전 하자와 하자담보책임기간이 1, 2, 3, 5년인 하자가 이미 발생한 상황이었고" -/
  f2 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.causeOn = none
  /-- [s31] 원문: "원고가 회생계획안 심리를 위한 관계인집회가 끝날 때까지 채권신고를 하지 않았고" -/
  f3 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.filedOn = none
  /-- [s41] 원문: "채권자인 한국토지주택공사는 이 사건 회생절차에 참가하지 않았다" -/
  f10 : w.creditorFiledFull = some false
  /-- [s31] 원문: "관리인이 그 채권을 회생채권자 목록에 기재하지 아니하여" -/
  f5 : w.listed = some false
  /-- [s12] 원문: "2015. 1. 7. 회생절차개시결정을 받고" -/
  f6 : w.commence = some 20150107
  /-- [s12] 원문: "2015. 7. 3. 회생계획인가결정을 받았다" -/
  f7 : w.confirmed = some true
  /-- [s13] 원문: "피고에 대한 회생절차는 2016. 10. 27. 종결되었다" -/
  f8 : w.terminatedOn = some 20161027

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "이 사건 구상금 채권의 주요한 발생 원인이다" -/
  a1 : w.mainCause

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.confirmed = some true ∧ Rehab118 w ∧ Absent w := by
  refine ⟨hf.f7, ?_, Or.inr hf.f5, Or.inl ?_⟩
  · simp [Rehab118, CauseBefore, hf.f1, hf.f2, hf.f9, ha.a1]
  · simp [NotFiled, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .other
    causeBefore := some true
    mainCause := True
    filed := some false
    listed := some false
    commence := some 20150107
    confirmed := some true
    terminatedOn := some 20161027
    creditorFiledFull := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2021Da227476
