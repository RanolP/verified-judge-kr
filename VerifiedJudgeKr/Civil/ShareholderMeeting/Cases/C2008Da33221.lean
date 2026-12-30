import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2008-08-11 선고 2008다33221 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2008-08-11_2008다33221.md` (sha256 `780889304c4b3f2d…`).
문장 대장: `docs/shmeet376/ledger/2008다33221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2008Da33221

namespace I1

/-!
## 쟁점 2008다33221-1 — 보정용

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s12] 원문: "원고가 이 사건 주주총회 결의의 취소를 구할 소의 이익이 없게 되었고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외인이 원심의 변론종결일 이후인 2008. 3. 27. 사임하고" -/
  f1 : w.officersLeft = some true
  /-- [s12] 원문: "그 후 새로운 주주총회 결의에 의하여 후임 감사가 선출되어 그 선임등기까지 마친 사실" -/
  f2 : w.successorsElected = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 새로운 주주총회 결의가 부존재 또는 무효라거나 결의가 취소되었다고 볼 자료가 없는 이상" -/
  a1 : ¬ w.successorDefective

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoInterest w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officersLeft := some true
    successorsElected := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2008Da33221
