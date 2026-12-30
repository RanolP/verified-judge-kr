import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2001-10-09 선고 99두4563 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-10-09_99두4563.md` (sha256 `f0a6300347066199…`).
문장 대장: `docs/devcharge5/ledger/99두4563.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C99Du4563

namespace I1

/-!
## 쟁점 99두4563-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s8] 원문: "부과종료시점을 원고가 피고로부터 건축물의 사용검사를 받은 날로 인정한 것은 옳고"

**미증명** (no_facts): 토지 개발과 건축을 함께 하는 사업이라 분양·착공·공사 완료는 더 이른 종료시점이 되지 않는다는 것까지는 나온다(부분 증명). 남는 예외인 임시사용승인이 있었는지 말하는 구절이 없고, 규칙에는 준공인가일이 원칙이라는 것을 바로 결론으로 내는 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부과종료시점을 원고가 피고로부터 건축물의 사용검사를 받은 날로 인정한 것" -/
  f1 : w.assumedEnd = some .approval
  /-- [s6] 원문: "면적 57,034㎡의 대지를 조성하여 아파트와 상가 등을 신축하는 내용의 주택건설사업계획을 승인받아" -/
  f2 : w.works = some .landAndBuilding
  /-- [s6] 원문: "그 건설사업을 마친 뒤 1997. 3. 26. 사용검사를 받았으며" -/
  f3 : w.projectEnd = some 19970326
  /-- [m1] 원문: "[1] 개발이익환수에관한법률 제9조 제3항 제2호" -/
  f4 : w.oldActApplied = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ EndsEarlyBy w .sale ∧ ¬ EndsEarlyBy w .buildStart ∧ ¬ EndsEarlyBy w .workDone := by
  have ho : ¬ OldAct w := by simp [OldAct, hf.f3, hf.f4]
  refine ⟨?_, ?_, ?_⟩ <;> simp [EndsEarlyBy, ho, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .approval
    works := some .landAndBuilding
    projectEnd := some 19970326
    oldActApplied := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두4563-2 — 검증용(사후 검증)

법원의 결론: 개발비용으로 공제한다
[s12] 원문: "그 토지의 가액은 법 제11조 제1항 제2호의 개발비용에 포함된다"

**미증명** (rule_gap): 순환: 다툰 것은 환지계획으로 추가 감보된 토지가 지방자치단체에 제공하거나 기부한 토지인지다(원심은 기부채납한 토지가 아니라고 했다). costKind를 기부채납으로, spent를 기부채납 완료로 두려면 "제공하거나 기부한 토지에 해당한다"는 결론을 받아야 한다. 규칙에는 감보를 기부로 볼 기준이 없다. 승인조건에 따른 것이라는 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "추후 감보율이 확정되어 추가로 원고의 토지가 감보되는 경우 그 부분도 원고가 부담한다는 등의 조건을 부가하였고" -/
  f1 : w.byLawOrCondition = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.costKind = some .donation ∧ w.spent = some true ∧ w.approvedSalePrice = some false → Deductible w := by
  rintro ⟨h1, h2, h3⟩
  simp [Deductible, h1, h2, h3, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    byLawOrCondition := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C99Du4563
