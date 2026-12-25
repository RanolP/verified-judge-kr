import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-03-22 선고 2016두51511 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-22_2016두51511.md` (sha256 `43269d818dee5c6b…`).
문장 대장: `docs/nts14/ledger/2016두51511.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du51511

namespace I2

/-!
## 쟁점 2016두51511-2 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s23] 원문: "원심의 이러한 판단은 정당하다"

**미증명** (rule_gap): 거래가 조세를 부당하게 감소시키는 것인지(국세기본법 §14③)가 다툼이다. 그 부당성 판단을 받으면 곧 결론이고, 법리는 목적·경위·합리적 이유·시간 간격을 "종합"하라고만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "투자자들에게 ELW를 매도하고" -/
  f1 : .holder ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2016Du51511
