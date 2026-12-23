import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-11-23 선고 2005두4731 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-23_2005두4731.md` (sha256 `addf45e9a482c927…`).
문장 대장: `docs/cit52/ledger/2005두4731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du4731

namespace I1

/-!
## 쟁점 2005두4731-1 — 보정용

법원의 결론: 부인하지 않는다
[s11] 원문: "덕일건설에 대한 업무무관 가지급금으로 볼 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 이 쟁점에서 법원이 한 판단은 대위변제가 원고 자신의 연대책임 이행이어서 업무무관 가지급금이 아니라는 것이다. 부당행위계산의 요건(이익 분여가 없다, 경제적 합리성이 있다, 특수관계가 없다)을 이 대위변제에 관하여 말하는 구절이 없다. '특수관계자인 덕일건설에게 … 자금을 지원한 것'은 법원이 배척한 견해의 일부라 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "보증채무 84억 7,000여 만 원 중 10억 9,000여 만 원을 대위변제한 것" -/
  f3 : w.form = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두4731-2 — 보정용

법원의 결론: 부인하지 않는다
[s12] 원문: "부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "덕일건설에 대하여는 구상권을 행사하지 않기로 한 행위" -/
  f3 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "행위가 경제적 합리성이 결여된 비정상적인 행위로서 부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단한 것은 정당하고" -/
  a1 : w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  exact not_denied_of_rational w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du4731
