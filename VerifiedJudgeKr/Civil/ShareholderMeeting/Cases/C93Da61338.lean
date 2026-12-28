import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1995-07-28 선고 93다61338 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1995-07-28_93다61338.md` (sha256 `374301f3c77ba8c9…`).
문장 대장: `docs/shmeet376/ledger/93다61338.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C93Da61338

namespace I1

/-!
## 쟁점 93다61338-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s16] 원문: "원고들로서는 위 선임결의의 무효확인을 구할 법률상의 이익이 있다고 할 것이다"

**미증명** (other): 순환: 후임 선임 결의에 하자가 있다는 특별한 사정(successorDefective)이 확인의 이익에 관한 바로 그 다툼이다. 규칙은 그것을 평가 술어로만 받으며, 다른 결의의 사실에서 끌어내는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사의 1991.5.6.자 임시주주총회 및 이사회에서 참가인이 다시 피고 회사의 대표이사 겸 이사로 선임되어" -/
  f1 : w.successorsElected = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    successorsElected := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다61338-2 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s16] 원문: "총회결의가 존재한다고 볼 수 없을 정도의 중대한 하자가 있는 경우에 해당하여 주주총회의 결의가 부존재한다고 할 것이고"

**미증명** (vocab_gap): 주주 아닌 사람들만 참석해 결의했다는 부존재사유가 규칙에 없다. ineligibleVoted로 옮기면 결의방법의 하자(취소사유)까지만 나온다. 진정한 주주에게 통지하지 않았다는 말은 없고 불참했다고만 하므로 noticeScope로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 1991.5.6.자 및 위 1992.12.30.자 각 임시주주총회는" -/
  f1 : w.meetingDate = some 19910506
  /-- [s15] 원문: "참가인 등을 이사로 선임하는 결의" -/
  f2 : w.matter = some .directorElection
  /-- [s16] 원문: "정당한 주주도 아닌 자들만이 참석하여 위와 같은 임원선임의 결의를 한 것" -/
  f3 : w.ineligibleVoted = some true
  /-- [s16] 원문: "주주들인 원고들과 소외 7은 전혀 참석하지 아니한 가운데" -/
  f4 : w.allAgreed = some false
  /-- [s15] 원문: "원고들 3인과 소외 7이 피고 회사의 총 발행주식 20,000주의 각 4분의 1인 5,000주씩을 소유하고 있었는데" -/
  f5 : w.soleShareholder = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : VotingDefect w ∧ ¬ Cured w := by
  exact ⟨Or.inr (Or.inl hf.f3), not_cured w hf.f4 hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19910506
    matter := some .directorElection
    ineligibleVoted := some true
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C93Da61338
