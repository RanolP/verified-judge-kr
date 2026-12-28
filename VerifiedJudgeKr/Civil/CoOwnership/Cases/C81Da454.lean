import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1982-12-28 선고 81다454 (점포명도)

원문: precedent-kr `민사/대법원/대법원_1982-12-28_81다454.md` (sha256 `91f94a574ab88b29…`).
문장 대장: `docs/coown265/ledger/81다454.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C81Da454

namespace I1

/-!
## 쟁점 81다454-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "피고의 배타적 사용이 공유지분 과반수의 결의에 의한 것이 아닌 이상 부적법한 것이라 할 것인즉"

**미증명** (court_undetermined): 과반수의 결의가 있었는지는 인정하지 않은 채 결의에 의한 것이 아닌 이상 부적법하다고 조건을 달아 말하고, 공유자라는 이유만으로 적법하다고 본 원심을 법리오해와 이유불비로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 건물이 원·피고와 위 소외인들의 공동상속재산으로서 그 공유에 속하여" -/
  f1 : w.claimantCoOwner = some true
  /-- [s13] 원문: "이 사건 건물이 원·피고와 위 소외인들의 공동상속재산으로서 그 공유에 속하여" -/
  f2 : w.party = some .coOwner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C81Da454
