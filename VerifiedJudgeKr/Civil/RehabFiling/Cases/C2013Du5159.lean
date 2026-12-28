import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2013-06-27 선고 2013두5159 (과징금 부과처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-06-27_2013두5159.md` (sha256 `8169e91cb42b2afe…`).
문장 대장: `docs/rehab152/ledger/2013두5159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Du5159

namespace I1

/-!
## 쟁점 2013두5159-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s13] 원문: "피고가 회생계획인가결정 후에 이 사건 토지의 명의신탁에 대하여 한 과징금 부과처분은 위법하다는 취지로 판단하였다"

**미증명** (no_facts): 관리인이 낸 회생채권자 목록에 이 과징금 청구권이 없었다는 구절이 없다. 채무자회생법에서 실권(Absent)은 신고도 없고 목록 기재도 없어야 나온다. 법원은 신고가 없었다는 것만 말하였다. 인가, 개시 전 원인, 미신고까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지에 관한 명의신탁등기가 마쳐졌으나 피고는 그 명의신탁에 대한 과징금 청구권" -/
  f1 : w.cause = some .violation
  /-- [s13] 원문: "원고에 대한 회생절차개시 전에 이 사건 토지에 관한 명의신탁등기가 마쳐졌으나" -/
  f2 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.causeOn = none
  /-- [s13] 원문: "피고는 그 명의신탁에 대한 과징금 청구권을 회생채권으로 신고하지 않았으므로" -/
  f3 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.filedOn = none
  /-- [s13] 원문: "회생계획인가결정 후에" -/
  f4 : w.confirmed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.confirmed = some true ∧ Rehab118 w ∧ NotFiled w := by
  refine ⟨hf.f4, ?_, ?_⟩
  · simp [Rehab118, CauseBefore, hf.f1, hf.f2, hf.f9]
  · simp [NotFiled, hf.f3, hf.f10]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .violation
    causeBefore := some true
    filed := some false
    confirmed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Du5159
