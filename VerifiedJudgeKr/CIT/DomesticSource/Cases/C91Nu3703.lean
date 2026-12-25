import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1992-01-21 선고 91누3703 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-01-21_91누3703.md` (sha256 `80954d4b31728cd6…`).
문장 대장: `docs/cit93/ledger/91누3703.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C91Nu3703

namespace I2

/-!
## 쟁점 91누3703-2 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s16] 원문: "원심의 설시이유도 수긍할 수 있고"

**미증명** (rule_gap): 다툼은 해외기자재 공급을 포함한 플랜트 단위 건설판매의 소득이 국내원천인지다. 규칙에는 일체의 거래로 보는 술어가 없고, 국내 작업만으로 증명하면 해외기자재 부분의 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "플랜트 자체를 하나의 단위로 하여 판매한 것" -/
  f1 : w.asserted = .business
  /-- [s22] 원문: "6개월을 초과하여" -/
  f2 : w.hasKRPE = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .business
    hasKRPE := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C91Nu3703
