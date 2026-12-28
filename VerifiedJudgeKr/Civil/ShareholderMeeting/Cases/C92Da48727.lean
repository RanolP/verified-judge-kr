import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-02-26 선고 92다48727 (결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1993-02-26_92다48727.md` (sha256 `82a52d2069513eee…`).
문장 대장: `docs/shmeet376/ledger/92다48727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da48727

namespace I1

/-!
## 쟁점 92다48727-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s10] 원문: "이는 다른 특별한 사정이 없는 한 유효한 것이라고 할 것인바, 원심이 같은 취지로 판단한 조치는 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: whole_meeting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주주의 의결권을 적법하게 위임받은 수임인과 다른 주주 전원이 참석하여 총회를 개최하는 데 동의하고 아무런 이의 없이 만장일치로 결의가 이루어졌다면" -/
  f1 : w.allAgreed = some true

theorem holding (w : World) (hf : Findings w) : Cured w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    allAgreed := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da48727
