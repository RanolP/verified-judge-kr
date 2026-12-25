import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-09-10 선고 2013두22437 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2013두22437.md` (sha256 `016a043753af7903…`).
문장 대장: `docs/gift38/ledger/2013두22437.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du22437

namespace I1

/-!
## 쟁점 2013두22437-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 것은 정당"

**미증명** (rule_gap): 과세관청의 평가 기준은 제1심 2012구합37210 b13·b15에 있다(주금납입일 전날까지의 종가 평균). 쟁점은 주금납입일과 이사회결의일 중 어느 날이 기준인지인데 이를 가르는 규칙이 없다. BeforeValueOk는 어느 쪽이 맞아도 성립해 목표로 삼지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "상증세법 제39조 제1항 제1호를 적용할 때" -/
  f1 : w.basis = some .capIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du22437
