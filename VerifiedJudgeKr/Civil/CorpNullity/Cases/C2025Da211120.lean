import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2025-09-11 선고 2025다211120 (주주지위확인의소[주식을 공동상속받은 자가 단독으로 회사에 명의개서절차이행 내지 주주권 확인을 청구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2025-09-11_2025다211120.md` (sha256 `b0c9ea402f2a230d…`).
문장 대장: `docs/corpnull429/ledger/2025다211120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2025Da211120

namespace I1

/-!
## 쟁점 2025다211120-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s31] 원문: "망인의 자녀인 원고 및 피고 2, 피고 3은 이 사건 주식을 상속받아 법정상속비율에 따라 공유하게 되었다"

**미증명** (vocab_gap): 주식을 얻은 원인이 양도가 아니라 상속이고, 지위도 단독 주주가 아니라 공유주주다. HoldsShares는 양도의 합의(transferMade)와 양도 제한만 보므로 상속에 따른 포괄승계와 공유를 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "그 후 피고 회사의 주주명부는 2023. 1. 30. 피고 3이 316,800주, 피고 2가 360,000주, 피고 4가 763,200주의 주주인 것으로 변경되었다" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2025Da211120
