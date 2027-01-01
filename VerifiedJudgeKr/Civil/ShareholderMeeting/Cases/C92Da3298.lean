import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-08-24 선고 92다3298 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1993-08-24_92다3298.md` (sha256 `a7f3ffb028f37be1…`).
문장 대장: `docs/shmeet376/ledger/92다3298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da3298

namespace I1

/-!
## 쟁점 92다3298-1 — hold-out(사후 검증)

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s10] 원문: "이 사건에 있어서와 같이 의원면직의 형식으로 해임된 경우에는 적용되지 않는다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: removal_by_meeting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 사직서에 기하여 의원면직의 형식으로 해임발령을 하였다" -/
  f1 : w.removedByMeeting = some false

theorem holding (w : World) (hf : Findings w) : ¬ RemovalDamages w := by
  rintro ⟨⟨h, _⟩, _⟩
  simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedByMeeting := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da3298
