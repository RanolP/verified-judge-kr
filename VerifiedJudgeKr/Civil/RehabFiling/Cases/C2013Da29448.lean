import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2014-09-04 선고 2013다29448 (손해배상등)

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2013다29448.md` (sha256 `2e88837eff311ab7…`).
문장 대장: `docs/rehab152/ledger/2013다29448.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Da29448

namespace I1

/-!
## 쟁점 2013다29448-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s11] 원문: "위 하자보수에 갈음한 원고의 손해배상청구권은 채무자회생법 제251조에 따라 실권되어 그 이행을 강제할 수 없다고 판단하였다"

**미증명** (rule_gap): 날짜 없이 인정한 사실(개시 전에 하자가 발생했다, 신고하지 않았다)로는 규칙에서 결론이 나오지 않는다. CauseBefore·NotFiled는 두 날짜 필드가 모두 값이면 causeBefore·filed를 보지 않는데, 하자 발생일·신고일이 값이 없다(none)고 말하는 구절이 없다. 판결문에 날짜가 없다는 것은 구절이 아니어서 전제로 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "하자보수에 갈음한 손해배상청구권이 성립하였으므로" -/
  f1 : w.cause = some .defect
  /-- [s11] 원문: "회생절차가 개시되기 전에 이미 원고가 주장하고 있는 바와 같은 하자가 발생하여" -/
  f2 : w.causeBefore = some true
  /-- [s11] 원문: "원고가 대동종합건설에 대한 회생절차에서 이를 회생채권으로 신고하지 않았고" -/
  f3 : w.filed = some false
  /-- [s11] 원문: "그 채권이 회생채권자 목록에도 기재되지 않은 상태로" -/
  f4 : w.listed = some false
  /-- [s11] 원문: "회생계획이 인가되었으므로" -/
  f5 : w.confirmed = some true
  /-- [s16] 원문: "원고가 회생계획안 심리를 위한 관계인집회가 열리기 전인 2010. 1. 4. 대동종합건설에 대한 회생절차가 진행 중인 사실을 알게 되어" -/
  f6 : w.unaware = some false
  /-- [s16] 원문: "2010. 1. 4. 대동종합건설에 대한 회생절차가 진행 중인 사실을 알게 되어" -/
  f7 : w.awareOn = some 20100104

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ DueProcess w ∧ (w.causeOn = none → w.filedOn = none → ForfeitBase w) := by
  refine ⟨?_, fun hc hn => ⟨hf.f5, ?_, Or.inr hf.f4, Or.inl ?_⟩⟩
  · intro h
    have := h.2.1
    simp [hf.f6] at this
  · simp [Rehab118, CauseBefore, hf.f1, hf.f2, hc]
  · simp [NotFiled, hf.f3, hn]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .defect
    causeBefore := some true
    filed := some false
    listed := some false
    confirmed := some true
    unaware := some false
    awareOn := some 20100104 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Da29448
