import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2006-01-27 선고 2004다44575_44582 (주주총회결의불발효확인등)

원문: precedent-kr `민사/대법원/대법원_2006-01-27_2004다44575_44582.md` (sha256 `1dabbd0a9c91db4f…`).
문장 대장: `docs/shmeet376/ledger/2004다44575_44582.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2004Da44575_44582

namespace I1

/-!
## 쟁점 2004다44575_44582-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "그러한 정관변경을 결의한 주주총회결의 자체의 효력에는 아무런 하자가 없다고 할 것이다"

**미증명** (rule_gap): 종류주주총회의 결의(제435조)가 정관변경의 특별한 효력발생요건일 뿐이고 주주총회 결의의 하자가 아니라는 법리가 규칙에 없다. 결의에 다른 취소사유가 없다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "제2 정관변경을 내용으로 하는 주주총회결의" -/
  f1 : w.matter = some .charterAmend

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .charterAmend }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2004Da44575_44582
