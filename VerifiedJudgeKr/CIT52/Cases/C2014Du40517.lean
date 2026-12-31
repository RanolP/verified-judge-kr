import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2014-12-11 선고 2014두40517 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2014두40517.md` (sha256 `401cd4e7022626bf…`).
문장 대장: `docs/cit52/ledger/2014두40517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2014Du40517

namespace I1

/-!
## 쟁점 2014두40517-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "법인세법이 정한 부당행위계산 부인 규정에서의 시가 산정에 관한 법리를 오해하고 필요한 심리를 다하지 아니하거나 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나는 등의 위법이 없다"

**미증명** (rule_gap): 법원은 시가에 관한 증명책임이 과세관청에 있는데 골프카 부품의 시가 증명이 부족하다는 이유로 처분을 위법하다고 했다. 규칙에는 증명책임(시가 증명 부족이면 부인하지 못한다)이 없고, ¬ Denied를 끌어내려면 시가가 어느 방법으로도 정해지지 않는다는 사실(거래 형태, 비교 거래·감정가액의 부존재 등)이 필요한데 대법원 판결문에는 그런 인정사실이 없다. 거래 형태·상대방·가액도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "상속세 및 증여세법 제60조, 제62조 제2항 및 상속세 및 증여세법 시행령 제52조 제2항에서 정한 시가 평가방법에 의한 피고의 주장을 배척하는 취지" -/
  a1 : ¬ w.supplementaryLawful

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2014Du40517
