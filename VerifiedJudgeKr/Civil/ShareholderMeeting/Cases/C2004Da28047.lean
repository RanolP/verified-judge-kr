import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-09-24 선고 2004다28047 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2004-09-24_2004다28047.md` (sha256 `315af843391b5c71…`).
문장 대장: `docs/shmeet376/ledger/2004다28047.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2004Da28047

namespace I1

/-!
## 쟁점 2004다28047-1 — 보정용

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s13] 원문: "이 사건 조정조항 제1항은 명백히 위 1998. 9. 8. 자 임시주주총회결의의 부존재 또는 무효를 확인하는 내용을 담고 있으므로, 그 효력을 인정하기 어렵다"

**미증명** (rule_gap): 결의의 부존재·무효를 확인하는 화해·조정은 할 수 없고 조정조서에 효력이 없다는 법리(제380조·제190조의 대세효)가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "1998. 9. 8. 자 피고 회사의 임시주주총회결의의 무효확인을 구하는 원고의 이 사건 소" -/
  f1 : w.meetingDate = some 19980908

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19980908 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2004Da28047
