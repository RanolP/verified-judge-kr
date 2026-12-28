import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1992-02-28 선고 91다8715 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1992-02-28_91다8715.md` (sha256 `1312bbfe3813deab…`).
문장 대장: `docs/shmeet376/ledger/91다8715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C91Da8715

namespace I1

/-!
## 쟁점 91다8715-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심으로서는 이와 같은 특별사정의 존부를 가려 보아야 함에도 이에 이르지 아니한 채 이 사건 주주총회결의무효확인의 소가 소의 이익이 없는 부적법한 것으로 판단하였음은 주주총회결의의 무효확인의 소에 있어서 소의 이익에 관한 법리를 오해하여 심리를 다하지 아니한 위법이 있다"

**미증명** (court_undetermined): 소외 1을 해임한 1990. 1. 12.자 결의까지 부존재한지를 가려 보아야 한다고 심리미진으로 파기환송했다. 확인의 이익이 있다는 말은 그 결의 전부가 부존재라는 가정 아래에서 한 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 1을 이사로 선임한 피고의 1988.8.26.자 임시주주총회결의의 효력을 다투는" -/
  f1 : w.meetingDate = some 19880826
  /-- [s9] 원문: "원고들은 이 사건 소로서 소외 1을 이사로 선임한 피고의 1988.8.26.자 임시주주총회결의의 효력을 다투는" -/
  f2 : w.defendantCompany = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19880826
    defendantCompany := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C91Da8715
