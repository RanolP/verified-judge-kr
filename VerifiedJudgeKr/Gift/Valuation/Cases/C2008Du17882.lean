import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-04-28 선고 2008두17882 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-28_2008두17882.md` (sha256 `0bf1cf8ea6ad35bb…`).
원심: 서울고등법원 2008-09-10 선고 2008누299, precedent-kr `세무/하급심/서울고등법원_2008-09-10_2008누299.md` (sha256 `9b56590e704557a6…`).
문장 대장: `docs/inh60/ledger/2008두17882.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du17882

namespace I2

/-!
## 쟁점 2008두17882-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s17] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 우선매수청구권의 시가산정에 관한 법리오해 등의 위법이 없다"

**미증명** (rule_gap): 하급심(a27)으로 과세관청의 평가방법은 채웠다. suppApplied는 이 쟁점이 다투는 것(우선매수청구권에 어느 보충적 평가방법을 준용하고 어느 주식가액을 쓰는지) 자체여서 판단 전제로 받으면 순환이다. 법 제65조 제2항의 준용평가를 가르는 규칙이 없다(ledger_gaps).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제2조 제1항, 제3항, 제31조 제1항, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "무상으로 이전한 것으로 볼 수 있어 증여세의 과세대상에 해당한다" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "이 사건 우선매수청구권" -/
  f3 : w.asset = .other
  /-- [원심 서울고등법원 2008-09-10 선고 2008누299 · a27] 원문: "제63조 제1항 제1호 가목에 의하여 2005. 1. 10. 및 같은 달 11.을 평가기준일로 하여"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 과세대상 여부와 시가 산정 방법을 다투었고 과세관청이 쓴 방법 자체는 다투지 않았다. -/
  f4 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 우선매수청구권의 시가를 산정하기 어려울 뿐만 아니라" -/
  a1 : HardToAssess w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.suppApplied → Lawful w := by
  intro h
  simp only [Lawful, hf.f4]
  exact ⟨Or.inl ha.a1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .other
    method := .supplementary }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he
  cases he

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2008Du17882
