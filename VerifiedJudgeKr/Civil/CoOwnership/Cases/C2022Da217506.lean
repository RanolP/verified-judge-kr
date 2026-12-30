import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2022-06-30 선고 2022다217506 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2022-06-30_2022다217506.md` (sha256 `fe9cb3e516847f86…`).
문장 대장: `docs/coown265/ledger/2022다217506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da217506

namespace I1

/-!
## 쟁점 2022다217506-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s19] 원문: "원심의 이러한 조치에는 민사소송법 제67조가 정하고 있는 필수적 공동소송에 관한 법리를 위반한 잘못이 있다"

**미증명** (rule_gap): 규칙의 w.allParties = some false는 분할의 소에서 공유자가 빠진 경우다. 이 사안은 원고가 다른 공유자들을 피고로 소를 냈는데 항소심이 항소하지 않은 공동피고들을 빼고 심판한 것이다. 공동소송인 일부의 상소가 전원에게 미친다는 법리는 규칙에 없다. PartitionBarred로 증명하면 분할청구가 막힌다는 다른 결론이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지의 공유자 중 1인인 원고" -/
  f1 : w.claimantCoOwner = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da217506
