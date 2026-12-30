import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2001-11-27 선고 2000다33638_33645 (건물철거등·소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2001-11-27_2000다33638_33645.md` (sha256 `989aba9f6992021e…`).
문장 대장: `docs/coown265/ledger/2000다33638_33645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2000Da33638_33645

namespace I1

/-!
## 쟁점 2000다33638_33645-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s17] 원문: "소수지분권자가 될 원고는 과반수 지분권자가 될 피고에 대하여 이 사건 계쟁 토지의 인도와 지상 건물 부분의 철거를 구할 수 없다"

**미증명** (rule_gap): 피고는 165/287 지분의 취득시효를 완성해 이전등기를 받을 수 있는 지위에 있을 뿐 아직 지분권자가 아니다(s17 "과반수 지분권자가 될 피고"). 규칙의 backingShare는 상대방이 공유자이거나 공유자에게서 허락받았을 때의 지분이고, 장차 과반수 지분을 이전받을 시효완성 점유자를 과반수 지분권자와 같이 보는 법리(s16이 인용한 95다24586)가 규칙에 없다. 피고를 165/287 지분을 가진 공유자로 옮기면 증명되지만 구절보다 더 말하는 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고가 이 사건 계쟁 토지를 원고와의 협의 없이 배타적으로 점유·사용하고 있으므로" -/
  f1 : w.exclusive = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2000Da33638_33645
