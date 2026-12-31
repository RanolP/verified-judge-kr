import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1993-05-11 선고 91누10787 (노동조합규약변경보완시정명령취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-05-11_91누10787.md` (sha256 `6a52d7da95493322…`).
문장 대장: `docs/cba32/ledger/91누10787.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C91Nu10787

namespace I1

/-!
## 쟁점 91누10787-1 — 검증용(사후 검증)

법원의 결론: 문제 된 단체협약 조항이나 노동조합 규약이 강행규정에 어긋난다
[s39] 원문: "법 제33조 제1항 본문의 규정에 위반되는 것이고 따라서 그 규약의 변경, 보완을 지시한 피고의 이 사건 처분은 적법한 것이라고 할 것인바"

이 판결이 스스로 세운 법리로 증명함: ratify_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "단체교섭위원회가 충분한 교섭 후에 확대간부회의의 심의를 거쳐 조합원의 찬반투표로 결정하여 체결하고" -/
  f1 : w.ratifyAfterDeal = some true

theorem holding (w : World) (hf : Findings w) : RatifyClauseVoid w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ratifyAfterDeal := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C91Nu10787
