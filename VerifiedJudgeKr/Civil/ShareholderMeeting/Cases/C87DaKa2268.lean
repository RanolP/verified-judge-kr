import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1988-06-14 선고 87다카2268 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1988-06-14_87다카2268.md` (sha256 `b80de880f6751188…`).
문장 대장: `docs/shmeet376/ledger/87다카2268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C87DaKa2268

namespace I1

/-!
## 쟁점 87다카2268-1 — hold-out(사후 검증)

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s14] 원문: "원고의 퇴직금청구권이 시효에 걸리지 아니한 것은 분명하므로 시효소멸의 항변을 배척한 결론은 정당하다"

**미증명** (rule_gap): 쟁점은 임원 퇴직금청구권의 소멸시효다. 규칙은 제388조의 보수 근거만 담고 시효는 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1980.4.17 피고회사의 상임이사로 취임하여 근무하다가" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C87DaKa2268
