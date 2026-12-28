import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2025-02-13 선고 2024다304053 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2025-02-13_2024다304053.md` (sha256 `f8d5a2ff5cbf039a…`).
문장 대장: `docs/coown265/ledger/2024다304053.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2024Da304053

namespace I1

/-!
## 쟁점 2024다304053-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "합리적인 현물분할이 가능한지를 더 심리해 보지 아니한 채 전면적 가액보상을 명한 원심판결에는"

**미증명** (court_undetermined): 현물분할이 불가능하거나 가액이 현저히 감손된다고 단정할 수 없다고만 하고(s17, s20), 합리적인 현물분할이 가능한지 더 심리하라며 파기환송하였다(s25). 가격배상의 상당성·공평(awardProper, compensationFair)에 관한 최종 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "전면적 가액보상을 명한 원심판결" -/
  f1 : w.method = some .compensation
  /-- [s13] 원문: "원고는 이 사건 토지의 91.74% 지분 소유자" -/
  f2 : w.claimantCoOwner = some true
  /-- [s13] 원문: "91.74% 지분 소유자" -/
  f3 : w.claimantShare = some (.frac 9174 10000)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .compensation
    claimantCoOwner := some true
    claimantShare := some (.frac 9174 10000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2024Da304053
