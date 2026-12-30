import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-07-13 선고 2021다304601 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2023-07-13_2021다304601.md` (sha256 `2c799c1cd88de949…`).
문장 대장: `docs/coown265/ledger/2021다304601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2021Da304601

namespace I1

/-!
## 쟁점 2021다304601-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "다른 현물분할 방법이 가능한지에 대하여 충분히 심리하였어야 한다"

**미증명** (court_undetermined): 원심이 든 사정만으로는 현물분할이 불가능하거나 가액이 현저히 감손된다고 보기 어렵다고 하면서(s26), 다른 현물분할 방법이 가능한지 더 심리하라며 파기환송하였다(s31, s33). 원심이 명한 분할 방법이 무엇인지도 판결문에 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 토지 중 510/7,700 지분에 관하여 임의경매로 인한 매각을 원인으로 소유권이전등기를 마쳤다" -/
  f1 : w.claimantCoOwner = some true
  /-- [s24] 원문: "510/7,700 지분" -/
  f2 : w.claimantShare = some (.frac 510 7700)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 510 7700) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2021Da304601
