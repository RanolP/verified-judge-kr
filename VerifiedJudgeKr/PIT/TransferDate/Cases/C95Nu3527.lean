import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1995-09-15 선고 95누3527 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-09-15_95누3527.md` (sha256 `a5e330f382ae3bd6…`).
문장 대장: `docs/pit98/ledger/95누3527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C95Nu3527

namespace I1

/-!
## 쟁점 95누3527-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s9] 원문: "이로 인하여 잔대금의 지급기일이 연장되었다 하여 당초의 약정이 연불조건 매매로 변경되는 것은 아니라 할 것이다"

**미증명** (no_facts): 법원은 잔대금 지급방법의 재약정으로 지급기일이 연장되었어도 연불조건 매매가 되지 않는다고만 판단했다. 계약일, 대금 지급일, 등기일, 당초 약정의 분할 횟수·지급기일, 처분이 양도시기로 본 날을 말하는 구절이 하나도 없어 시기를 어느 날로도 끌어낼 수 없다. '연불조건이 아니다'라는 결론 자체는 규칙의 목표(시기가 어느 사건의 날로 정해진다)로 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제53조 제1항 제1호, 제53조 제1항 제2호" -/
  f1 : w.decreeBefore = some 12564
  /-- [s9] 원문: "이 사건 대지에 대한 매매계약에 따라 대금의 반 이상이 지급된 후" -/
  f2 : w.kind = .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12564
    kind := .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누3527-2 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s13] 원문: "이 사건 대지의 양도시기는 위 대금의 청산 이전에 그 지분이전등기가 된 부분에 대하여는 그 이전등기가 행해진 때이고, 나머지 부분에 대하여는 위 대금청산시인 이 사건 담보부동산에 대한 소유권이전등기가 있었던 때이며"

**미증명** (no_facts): 법원은 대금청산 전에 지분이전등기가 된 부분은 그 등기 때, 나머지 부분은 대금청산시(담보부동산의 대물변제 이전등기 때)가 양도시기라는 원심을 수긍했으나, 지분이전등기일·등기원인일·대금청산일(담보부동산 이전등기일)과 처분이 본 날을 말하는 구절이 없다. 또 한 자산이 지분별로 시기가 갈리는데 World는 한 자산에 한 시기만 적으므로 '청산 전 등기'(regBeforePay)를 대지 전체에 대한 판단으로 받으면 구절보다 넓어져 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제53조 제1항 제1호, 제53조 제1항 제2호" -/
  f1 : w.decreeBefore = some 12564
  /-- [s13] 원문: "이 사건 대지에 대한 매매계약에 따른 소유권이전등기" -/
  f2 : w.kind = .sale
  /-- [s13] 원문: "이 사건 대지의 양도시기는" -/
  f3 : w.acquisition = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12564
    kind := .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C95Nu3527
