import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1992-09-22 선고 91누13205 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-22_91누13205.md` (sha256 `47fd65096e26b011…`).
문장 대장: `docs/cit52/ledger/91누13205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C91Nu13205

namespace I1

/-!
## 쟁점 91누13205-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s31] 원문: "저가양도가 아니라고 본 판시 결론은 결국 정당하므로"

**미증명** (circular): 다툰 점은 1주당 240원의 양도가액이 시가에 미달하는지 하나인데, 그 답("양도가액은 정당한 가액으로 볼 것", s30)을 시가보다 낮지 않다(¬ Below w)는 전제로 받고 있었다. 이것은 결론("저가양도가 아니라고 본 판시 결론은 결국 정당", s31)과 같은 말이고, 거기서 결론까지 규칙이 하는 일이 없다. 사실에서 끌어낼 수도 없다. 법원이 받아들인 평가액은 240.76원이라 규칙대로 비교하면 0.76원 낮고, 법원은 그 차이를 저가양도로 보지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "1983.12.31. 소외 롯데칠성음료주식회사(이하 롯데칠성이라 한다)에 이를 1주당 금 240원씩 합계 금 120,000,000원에 양도하고" -/
  f3 : w.form = .transfer
  /-- [s8] 원문: "1983.12.31. 소외 롯데칠성음료주식회사(이하 롯데칠성이라 한다)에 이를 1주당 금 240원씩 합계 금 120,000,000원에 양도하고" -/
  f4 : w.actDate = 19831231
  /-- [s8] 원문: "이를 1주당 금 240원씩 합계 금 120,000,000원에 양도하고" -/
  f5 : w.price = 240
  /-- [s8] 원문: "실권주 500,000주(이하 이 사건 주식이라 한다)" -/
  f6 : w.qty = 500000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "그 평가가액에 기초한 이 사건 주식의 양도가액은 정당한 가액으로 볼 것이므로" -/
  a1 : ¬ Below w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := 19831231
    form := .transfer
    price := 240
    qty := 500000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  rintro ⟨m, hm, -, -⟩
  cases hm with
  | comparable c hc => simp [ComparableOk, model, World.base] at hc
  | listedClose v h1 => simp [model, World.base] at h1
  | listedCloseControl v h1 => simp [model, World.base] at h1
  | appraisal v _ _ h3 => simp [model, World.base] at h3
  | appraisalAvg v₁ v₂ _ _ h3 => simp [model, World.base] at h3
  | supplementary v _ _ h3 => simp [model, World.base] at h3
  | rate r h1 => simp [model, World.base] at h1

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누13205-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "원심으로서는 모름지기 롯데주조와 원고가 위 시행령 소정의 특수관계자에 해당하는지의 여부를 비롯한 위 초과액의 범위에 관하여 심리, 판단하였어야 할 것이다"

**미증명** (court_undetermined): 법원은 고가매입 주장에 대한 원심의 판단 유탈을 이유로 파기환송하면서 롯데주조와 원고의 특수관계 해당 여부와 초과액의 범위를 심리하라고 했을 뿐, 부당행위계산 부인 여부의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "신주발행시 실권주 500,000주(이하 이 사건 주식이라 한다)를 1주당 액면가액인 금 1,000원씩 인수하였다가" -/
  f3 : w.form = .newShare
  /-- [s8] 원문: "1982.5.27. 그룹사인 소외 주식회사 롯데주조(이하 롯데주조라 한다)의 신주발행시" -/
  f4 : w.actDate = 19820527
  /-- [s8] 원문: "1주당 액면가액인 금 1,000원씩 인수하였다가" -/
  f5 : w.price = 1000
  /-- [s8] 원문: "실권주 500,000주(이하 이 사건 주식이라 한다)" -/
  f6 : w.qty = 500000
  /-- [s8] 원문: "그룹사인 소외 주식회사 롯데주조" -/
  f7 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := 19820527
    form := .newShare
    price := 1000
    qty := 500000
    tiesFromTaxpayer := [.groupAffiliate none] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C91Nu13205
