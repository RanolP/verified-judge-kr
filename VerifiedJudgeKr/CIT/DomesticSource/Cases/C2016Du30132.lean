import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2019-12-24 선고 2016두30132 (법인세징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2019-12-24_2016두30132.md` (sha256 `434a063a27c8a4d6…`).
문장 대장: `docs/cit93/ledger/2016두30132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2016Du30132

namespace I1

/-!
## 쟁점 2016두30132-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s26] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 다툼은 한·독 조약의 5%와 15% 제한세율 중 어느 것인가다. 어느 쪽이든 조약 혜택이 있어 `Shielded`로는 승패가 갈리지 않는다. 규칙에 세율 단계와 직접 보유 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "배당금(이하 ‘이 사건 배당소득’이라고 한다)" -/
  f1 : w.asserted = .dividend
  /-- [m1] 원문: "제10조 제2항 (가)목" -/
  f2 : w.claimed = some .germany

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .germany }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2016Du30132
