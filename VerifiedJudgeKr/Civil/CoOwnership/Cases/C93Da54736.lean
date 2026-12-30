import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1995-04-07 선고 93다54736 (부동산소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_1995-04-07_93다54736.md` (sha256 `46cb95bf11b3016d…`).
문장 대장: `docs/coown265/ledger/93다54736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C93Da54736

namespace I1

/-!
## 쟁점 93다54736-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "공유물의 보존행위에 해당하는지 여부를 심리하였어야 함에도 불구하고 이에 이르지 아니한 원심판결"

**미증명** (court_undetermined): 다른 공유자(소외 2)의 진의를 심리하지 않았다고 파기환송했다. 소외 2의 태도가 등기를 유지하겠다는 취지라면 이해와 충돌한다고 가정하여 말했을 뿐이어서 w.conflictsOthers의 값을 정할 수 없다. 충돌한다고 인정되면 보존행위가 되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "공유물의 보존행위로서 이 사건 부동산 중 위 소외 2의 지분에 해당하는 부분까지 말소를 구하는" -/
  f1 : w.solo = some .cancelVoidReg

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.conflictsOthers = some true → SoloNotPreserving w := by
  intro h
  exact ⟨hf.f1, Or.inr h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solo := some .cancelVoidReg }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C93Da54736
