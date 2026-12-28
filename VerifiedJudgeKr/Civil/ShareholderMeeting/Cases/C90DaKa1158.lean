import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1991-12-13 선고 90다카1158 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1991-12-13_90다카1158.md` (sha256 `9930506d70ff6900…`).
문장 대장: `docs/shmeet376/ledger/90다카1158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C90DaKa1158

namespace I1

/-!
## 쟁점 90다카1158-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s10] 원문: "그 이전인 1986.4.10. 주주총회결의부존재확인을 구할 법률상 이익은 특별한 사정이 없는 한 존재하지 않는다 할 것이어서 원심의 위와 같은 판단은 그 결론에 있어 정당하다"

**미증명** (rule_gap): 원고가 후임 선임 결의의 부존재를 함께 주장했고, 대법원은 원심이 그 특별사정을 가리지 않은 것은 잘못이라고 하면서 후속 결의를 다투는 소가 신의칙에 어긋나 부적법하다는 이유로 결론만 유지했다. 후임 선임 결의에 하자가 없다는 판단이 없고, 신의칙으로 이어지는 이 길은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 1986.4.10.자 임시주주총회에서 이사로 선임된 소외 2, 소외 5, 감사로 선임된 소외 6과 같은 해 10.31.자 임시주주총회에서 이사로 선임된 소외 3이 1987. 3. 12 모두 사임하고" -/
  f1 : w.officersLeft = some true
  /-- [s8] 원문: "같은 날짜 임시주주총회에서 소외 4, 소외 7 등이 새로운 이사 및 감사로 선임되었으며" -/
  f2 : w.successorsElected = some true
  /-- [s8] 원문: "1986.4.10. 피고회사의 주주 중 원고를 제외한 나머지 5명의 주주들이 임시주주총회를 개최하여" -/
  f3 : w.meetingDate = some 19860410

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.officersLeft = some true ∧ w.successorsElected = some true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officersLeft := some true
    successorsElected := some true
    meetingDate := some 19860410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C90DaKa1158
