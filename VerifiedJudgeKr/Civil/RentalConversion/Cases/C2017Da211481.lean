import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2020-08-27 선고 2017다211481 (부당이득금[공공 임대주택의 분양전환 시 법령에 따른 정당한 분양전환가격을 초과하여 지급한 분양대금에 대하여 부당이득반환을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2020-08-27_2017다211481.md` (sha256 `db31a5ac95a97d32…`).
문장 대장: `docs/rent21/ledger/2017다211481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da211481

namespace I1

/-!
## 쟁점 2017다211481-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s45] 원문: "이러한 원심의 판단에는 논리나 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나 필요한 심리를 다하지 않은 위법이 있다"

**미증명** (rule_gap): 규칙은 실제 건축비(`costActual`)를 금액으로만 받고 무엇으로 증명하는지는 다루지 않는다. 법원은 실제 건축비의 금액을 정하지 않고 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 2017다211481-2 — 검증용(사후 검증)

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s64] 원문: "피고가 우선분양전환권자인 원고들로부터 지급받은 분양대금이 구 임대주택법 등 관련 법령에 따라 산정한 분양전환가격을 초과한다면 그 초과하는 범위에서 분양계약은 무효이고"

**미증명** (no_facts): 공공건설임대주택이고 전용면적이 85제곱미터 이하라는 사실을 이 아파트에 대해 적은 구절과 분양전환일이 없어 `PriceRegulated`가 서지 않는다. 원심 판단도 "초과한다면"이라는 가정이고, 정당한 가격의 산정이 다툰 점이며 그 부분이 파기환송되어 초과 판단을 `exceedsJudged`로 받을 수 없다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "우선분양전환권자인 원고들로부터 지급받은 분양대금" -/
  f1 : w.priorityBuyer = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017다211481-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s74] 원문: "택지비의 해석에 관한 법리를 오해하여 판결에 영향을 미친 위법이 없다"

**미증명** (rule_gap): 규칙은 택지비의 항목별 산정을 다루지 않는다(Rules.lean "다루지 않는 것"). 법원의 결론은 선납할인금을 공제하고 실제 납부한 대금을 기준으로 해야 한다는 것이다(s72).
-/

end I3

namespace I4

/-!
## 쟁점 2017다211481-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s81] 원문: "이러한 원심의 판단에는 분양전환가격 산정의 기초가 되는 감정평가금액에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 규칙은 감정평가금액(`appraisal`)을 하나의 금액으로만 받고, 재평가가 있으면 특별한 사정이 없는 한 재평가 금액을 쓴다는 법리(s78)를 담지 않는다. 두 평가의 금액도 판결문에 없다.
-/

end I4

end VJK.Civil.RentalConversion.Cases.C2017Da211481
