import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2022-09-07 선고 2022다244805 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2022-09-07_2022다244805.md` (sha256 `0b9780cf31d84c79…`).
문장 대장: `docs/coown265/ledger/2022다244805.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da244805

namespace I1

/-!
## 쟁점 2022다244805-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s29] 원문: "적정하고도 합리적인 가격을 배상시키는 방법에 의한 분할이라고는 도저히 볼 수 없다"

**미증명** (rule_gap): 순환: 가격배상이 적정하고 공평한지가 쟁점이어서, 위법(MethodUnlawful)을 증명하려면 공평을 해친다는 판단(s29, ¬ w.compensationFair)을 전제로 받아야 한다. 감정가 2,145,356,730원(s16), 지분 7/9의 매매가 42억 원(s28), 감정 기준일과 변론종결일(s27)은 있으나, 지분가격을 분할 시점에 가까운 사실심 변론종결일의 시가로 평가해야 한다는 법리(s11)와 그 수치를 담을 필드가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고에게 지분의 가액을 지급하는 전면적 가격배상 방법에 따른 분할을 명하면서" -/
  f1 : w.method = some .compensation

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .compensation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da244805
