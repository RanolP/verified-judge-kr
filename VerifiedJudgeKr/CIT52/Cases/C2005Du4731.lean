import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-11-23 선고 2005두4731 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-23_2005두4731.md` (sha256 `addf45e9a482c927…`).
원심: 대전고등법원 2005-04-21 선고 2004누2163, precedent-kr `세무/하급심/대전고등법원_2005-04-21_2004누2163.md` (sha256 `26a8ae14973afbba…`).
문장 대장: `docs/cit52/ledger/2005두4731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du4731

namespace I1

/-!
## 쟁점 2005두4731-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "덕일건설에 대한 업무무관 가지급금으로 볼 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 이 쟁점에서 법원이 한 판단은 대위변제가 원고 자신의 연대책임 이행이어서 업무무관 가지급금이 아니라는 것이다. 부당행위계산의 요건(이익 분여가 없다, 경제적 합리성이 있다, 특수관계가 없다)을 이 대위변제에 관하여 말하는 구절이 없다. '특수관계자인 덕일건설에게 … 자금을 지원한 것'은 법원이 배척한 견해의 일부라 전제로 쓰지 않았다. 원심 판결문(a53, a58~a59)도 연대책임에 기한 지급이어서 부당행위계산에 해당한다고 본 처분이 위법하다는 결론만 적었고, 이익 분여·경제적 합리성을 따로 판단한 구절이 없다. 덕일건설의 주주 구성(a15)과 분할계획서의 주식 배정(a16)은 있으나 행위 당시 원고의 주주·출자비율을 직접 말하는 구절이 아니어서 특수관계 사실로 옮기지 않았다.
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

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s12] 원문: "부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "덕일건설에 대하여는 구상권을 행사하지 않기로 한 행위" -/
  f3 : w.form = .other
  /-- [원심 대전고등법원 2005-04-21 선고 2004누2163 · a23] 원문: "원고는 2000. 5. 8. 덕일건설과 사이에 원고가 15억 원을 한도로 덕일건설의 위 보증채무를 변제하되 변제된 금액에 대하여는 주채무자를 상대로 구상권을 행사하고 덕일건설에 대하여는 이를 행사하지 아니한다는 취지의 합의를 한"
  상급심에서 파기·배척되지 않음: 원심의 다툼 없는 사실(처분의 경위)이다. 상고이유는 연대책임·부당행위계산의 법리와 대손 손금산입을 다투었고, 대법원은 s12에서 이 약정을 전제로 원심 판단을 정당하다고 했다. 파기 사유는 대손요건 심리미진(s16)으로 이 사실과 무관하다. -/
  f4 : w.actDate = 20000508

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "행위가 경제적 합리성이 결여된 비정상적인 행위로서 부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단한 것은 정당하고" -/
  a1 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, _, hn⟩
  exact ha.a1 hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    rational := True
    actDate := 20000508 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du4731
