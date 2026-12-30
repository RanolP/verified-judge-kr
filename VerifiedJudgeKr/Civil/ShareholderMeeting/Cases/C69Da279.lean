import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1969-05-13 선고 69다279 (주주총회및이사회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1969-05-13_69다279.md` (sha256 `de4ac4a703d0ef50…`).
문장 대장: `docs/shmeet376/ledger/69다279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C69Da279

namespace I1

/-!
## 쟁점 69다279-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "이는 판결결과에 영향이 있다 할 것이니 원판결 중 원고 패소부분을 파기하고 이 부분에 관한 사건을 대구고등법원으로 환송하기로 하고"

**미증명** (court_undetermined): 대표이사의 위임 여부와 나머지 주주가 명목상 주주인지에 관한 심리미진·이유불비로 파기환송했고, 결의가 부존재하는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "1964. 11. 5.자 주주총회와 이사회의 각 결의" -/
  f1 : w.meetingDate = some 19641105

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19641105 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C69Da279
