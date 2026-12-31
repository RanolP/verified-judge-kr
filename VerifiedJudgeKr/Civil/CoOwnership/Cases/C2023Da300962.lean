import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2024-02-29 선고 2023다300962 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2024-02-29_2023다300962.md` (sha256 `36c4c2bec7569e77…`).
문장 대장: `docs/coown265/ledger/2023다300962.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2023Da300962

namespace I1

/-!
## 쟁점 2023다300962-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "피고 3은 등기의무자가 아니므로, 피고 3에게 말소등기절차 이행을 명할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 3은, 2022. 1. 12. 소외 1 앞으로 이 사건 토지 중 1/36 지분에 관하여 가등기를 마쳐주고, 2022. 5. 6. 소외 2 회사 앞으로 이 사건 토지 중 2/36 지분에 관하여 가등기를 마쳐준 사실" -/
  f1 : w.cancelTarget = some .grantor

theorem holding (w : World) (hf : Findings w) : CancelOrderUnlawful w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cancelTarget := some .grantor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2023Da300962
