import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2013-07-11 선고 2011두16971 (법인세 부과처분 취소등)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두16971.md` (sha256 `79a642dc52dac019…`).
문장 대장: `docs/cit28/ledger/2011두16971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2011Du16971

namespace I1

/-!
## 쟁점 2011두16971-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s31] 원문: "업무무관 가지급금에서의 업무관련성에 관한 법리를 오해하거나"

**미증명** (rule_gap): 가지급금 요건(특수관계·대여 실질·업무무관)을 법원의 결론 문장에서 그대로 전제로 받아야 성립한다(순환). 업무관련성을 거래 경위에서 끌어내는 규칙과 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "원고가 위 각 공사 관련 명목으로 럭스개발에 대여한 금원" -/
  f1 : w.pay = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "법인세법상 특수관계자의 지위에 있는 럭스개발" -/
  a1 : w.related
  /-- [s30] 원문: "원고의 업무와 관련하여 지급된 것이라거나 그 각 대여금의 상환기간 및 이자율을 정하여 대여하였다고 볼 만한 자료가 없다" -/
  a2 : ¬ w.businessRelated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .lending
    related := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두16971-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s46] 원문: "업무와 관련 없이 대상유동화전문회사에 가지급금을 지급한 것이라고 볼 수도 없다"

**미증명** (rule_gap): 다툼인 '회수 지연의 정당한 사유'를 전제로 받아야 성립한다(순환). 이행기를 장래 사유로 정한 사실을 담는 어휘와 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "원고는 위 각 배당금을 배당결의일에 수령하지 아니하고 미수배당금으로 계상" -/
  f1 : w.pay = .uncollected

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "이행기가 도래한 때에 지급받은 것에는 정당한 사유가 있다고 봄이 상당하며" -/
  a1 : w.delayJustified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected
    delayJustified := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2011Du16971
