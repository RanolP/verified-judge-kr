import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1987-05-12 선고 86누863 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누863.md` (sha256 `e58103349d095640…`).
문장 대장: `docs/pit101/ledger/86누863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C86Nu863

namespace I1

/-!
## 쟁점 86누863-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s17] 원문: "부과처분이 위법하다고 판단한 조치는 정당"

**미증명** (other): 1979~1981년 귀속분(1982년 이후분은 86누863-2). 산정 방식이 합리적이지 않다는 판단이 곧 결론이라 전제로 받지 않았다. 이 방식의 위법을 사실에서 끌어내는 일반 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1979년도부터" -/
  f1 : w.basis = .art55Pre1982
  /-- [s16] 원문: "아들인 원고 이승권에게" -/
  f2 : w.kin = some .child
  /-- [s16] 원문: "무상대여한 판시 토지" -/
  f3 : w.deal = .provide
  /-- [s16] 원문: "무상대여" -/
  f4 : w.price = 0
  /-- [s16] 원문: "총임대료액수에 토지의 시가표준액을 곱한 다음" -/
  f5 : w.usedMethod = some .buildingApportion

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55Pre1982
    kin := some .child
    deal := .provide
    usedMethod := some .buildingApportion }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86누863-2 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s17] 원문: "부과처분이 위법하다고 판단한 조치는 정당"

**미증명** (other): 1982~1984년 1기분(1981년 이전분은 86누863-1). 산정 방식이 합리적이지 않다는 판단이 곧 결론이라 전제로 받지 않았다. 이 방식의 위법을 사실에서 끌어내는 일반 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1984년도 1기분까지" -/
  f1 : w.basis = .art55
  /-- [s16] 원문: "아들인 원고 이승권에게" -/
  f2 : w.kin = some .child
  /-- [s16] 원문: "무상대여한 판시 토지" -/
  f3 : w.deal = .provide
  /-- [s16] 원문: "무상대여" -/
  f4 : w.price = 0
  /-- [s16] 원문: "총임대료액수에 토지의 시가표준액을 곱한 다음" -/
  f5 : w.usedMethod = some .buildingApportion

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    kin := some .child
    deal := .provide
    usedMethod := some .buildingApportion }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C86Nu863
