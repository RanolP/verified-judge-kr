import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2016-12-27 선고 2016다35123 (대여금)

원문: precedent-kr `민사/대법원/대법원_2016-12-27_2016다35123.md` (sha256 `b3fe5710280a0d0a…`).
문장 대장: `docs/rehab152/ledger/2016다35123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Da35123

namespace I1

/-!
## 쟁점 2016다35123-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s27] 원문: "이 사건 채권은 채무자회생법 제251조에 따라 피고에 대한 회생계획인가의 결정이 있은 때에 실권되었다고 봄이 타당하므로"

**미증명** (rule_gap): 신고일(2016. 2. 17.)은 판결문에 있으나 심리 관계인집회가 끝난 날이 없다. NotFiled는 두 날짜가 모두 값이면 날짜로만 정하므로, "관계인집회가 끝날 때까지 신고된 사실이 없다"(s23, filed = false)는 인정만으로는 신고하지 않았다는 결론이 나오지 않는다(hearingEnd = none은 whole로 적을 수 없는 필드다). 또 보증·대여일(2010. 8. 23.)은 원고의 주장(s14)으로만 나와 causeOn의 값으로도, 판결문에 날짜가 없다는 것으로도 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고의 피고에 대한 위 보증채권" -/
  f1 : w.cause = some .contract
  /-- [s25] 원문: "이 사건 채권은 회생절차개시 전의 원인으로 생긴 재산상의 청구권으로" -/
  f2 : w.causeBefore = some true
  /-- [s15] 원문: "2014. 12. 20. 피고에 대하여 회생절차개시결정이 내려졌고" -/
  f3 : w.commence = some 20141220
  /-- [s19] 원문: "2015. 9. 7. 피고에 대한 회생계획인가결정이 내려지자" -/
  f4 : w.confirmed = some true
  /-- [s23] 원문: "이 사건 채권은 회생채권자 목록에 기재되지 않았고" -/
  f5 : w.listed = some false
  /-- [s23] 원문: "회생계획안 심리를 위한 관계인집회가 끝날 때까지 회생채권으로 신고된 사실이 없다" -/
  f6 : w.filed = some false
  /-- [s24] 원문: "2016. 2. 17. 회생법원에 이 사건 채권을 추후 보완 신고하였으나 각하되었고" -/
  f7 : w.filedOn = some 20160217

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.causeOn = none → w.hearingEnd = none → ForfeitBase w := by
  intro hc hh
  refine ⟨hf.f4, ?_, Or.inr hf.f5, Or.inl ?_⟩
  · simp [Rehab118, CauseBefore, hf.f1, hf.f2, hc]
  · simp [NotFiled, hf.f6, hh]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .contract
    causeBefore := some true
    commence := some 20141220
    confirmed := some true
    listed := some false
    filed := some false
    filedOn := some 20160217 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Da35123
