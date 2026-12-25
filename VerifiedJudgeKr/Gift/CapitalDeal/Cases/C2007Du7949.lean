import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-08-20 선고 2007두7949 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-08-20_2007두7949.md` (sha256 `7b1c920b3ac727d2…`).
문장 대장: `docs/gift38/ledger/2007두7949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2007Du7949

namespace I1

/-!
## 쟁점 2007두7949-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 것은 정당"

**미증명** (no_facts): 쟁점은 증자 전 1주당 평가가액의 기준일(주금납입일 전날 대 이사회결의일)이다. 판결문은 이사회결의일 기준 주장을 배척했다고만 하고, 과세관청이 실제로 어느 날을 기준으로 평가했는지의 사실(valBase)을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 증자에 따른 이익의 계산방법" -/
  f1 : w.basis = some .capIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2007Du7949
