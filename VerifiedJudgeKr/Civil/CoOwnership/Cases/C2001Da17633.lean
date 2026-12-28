import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2002-02-08 선고 2001다17633 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2002-02-08_2001다17633.md` (sha256 `fe116e1eb2043dc5…`).
문장 대장: `docs/coown265/ledger/2001다17633.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2001Da17633

namespace I1

/-!
## 쟁점 2001다17633-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s10] 원문: "그 청약의 의사표시는 공유자의 한 사람인 원고 단독으로는 할 수 없고 권리자 모두가 공동으로만 할 수 있으므로"

**미증명** (rule_gap): 순환: 청약의 의사표시가 보존·관리행위인지 처분행위인지가 바로 다툰 점이어서, 처분행위라는 법원의 판단(s9)을 isDisposal로 받으면 결론을 전제로 받는 것이 된다. 규칙에는 준공유하는 청약권의 행사를 처분으로 보는 법리가 없다. 다른 준공유자가 동의하지 않았다는 인정사실도 따로 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 청약의 의사표시" -/
  f1 : w.act = some .other
  /-- [s10] 원문: "과반수 지분권자인 원고" -/
  f2 : w.approving = some .overHalf

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .other
    approving := some .overHalf }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2001Da17633
