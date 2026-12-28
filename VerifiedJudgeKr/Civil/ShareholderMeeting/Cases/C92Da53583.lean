import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-04-09 선고 92다53583 (이사해임청구)

원문: precedent-kr `민사/대법원/대법원_1993-04-09_92다53583.md` (sha256 `b5e1ebfcb26ce0f7…`).
문장 대장: `docs/shmeet376/ledger/92다53583.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da53583

namespace I1

/-!
## 쟁점 92다53583-1 — hold-out(사후 검증)

법원의 결론: 이사(감사) 해임 청구를 받아들인다
[s11] 원문: "이사의 해임에 관한 상법 제385조 제2항 소정의 “법령에 위반한 중대한 사실”이 있는 경우에 해당한다고 보아야 할 것이다"

**미증명** (vocab_gap): 순환: 법령에 위반한 중대한 사실인지가 바로 다툼이어서 graveMisconduct를 받을 수 없다. 행위(Act)에는 납입가장만 있고 경업금지의무(제397조 제1항) 위반을 옮길 값이 없다. 지분은 비율로만 나와 주식 수로 옮길 수 없고, 유회를 부결로 보는 규칙과 총회일·제소일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 원심피고 회사의 대표이사로서" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da53583
