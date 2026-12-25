import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-03-26 선고 92누15352 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-26_92누15352.md` (sha256 `2dde190689cc97b7…`).
문장 대장: `docs/pit96/ledger/92누15352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu15352

namespace I1

/-!
## 쟁점 92누15352-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "따라서 원심의 위와 같은 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1989.11.1. 소외인에게 대금 1억5천만 원에 매도하고, 소득세법 제95조 소정의 자산양도차익 예정신고를 하지 아니한 채 1990.5.경 위 법 제100조 소정의 과세표준확정신고를 하면서" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19891101 ≤ d ∧ d ≤ 19900531
  /-- [s8] 원문: "원고가 공동으로 상속 취득한 이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s8] 원문: "이 사건 부동산의 양도가액 및 취득가액을 기준시가에 의하여 결정한 조치" -/
  f3 : w.assessed = .standard
  /-- [s8] 원문: "과세표준확정신고를 하면서 양도가액에 대하여는 매수인 명의의 거래사실확인서와 인감증명서를 첨부하여 실지거래가액인 금 1억5천만 원으로" -/
  f4 : w.final = .actual
  /-- [s8] 원문: "자산양도차익 예정신고를 하지 아니한 채" -/
  f5 : w.prelim = .none
  /-- [s8] 원문: "소외인에게 대금 1억5천만 원에 매도하고" -/
  f6 : w.transferPrice = some 150000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고가 원고의 위와 같은 과세표준확정신고에 의하더라도 상속재산인 이 사건 부동산의 실지취득가액에 상당하는 상속개시 당시의 정상가액이 불분명하다고 보고 이 사건 부동산의 양도가액 및 취득가액을 기준시가에 의하여 결정한 조치를 지지하였다" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  simp only [Lawful, hf.f3]
  refine Or.inl ⟨hS, ?_, ?_⟩
  · refine not_filing_of_not_confirmed w ?_ ha.a1
    intro ⟨_, h⟩
    simp only [LawHas, Has, hd] at h
    omega
  · intro ⟨_, hl, _⟩
    simp only [DecLacks, Lacks, hd] at hl
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19891101
    final := .actual
    transferPrice := some 150000000 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19891101, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누15352-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s12] 원문: "실지양도가액의 범위 내에서 양도차익을 계산한 이 사건 과세처분이 적법한 것으로 본 원심의 판단은 정당하고"

**미증명** (rule_conflict): 법원은 기준시가 양도차익이 실지양도가액을 넘자 과세관청이 스스로 양도차익을 실지양도가액의 범위 안으로 줄여 과세한 처분을 적법하다고 했다. 그런데 World에는 '처분이 실제로 과세한 양도차익'을 담는 필드가 없고 standardGain(기준시가로 산정한 양도차익)만 있다. 인정사실(기준시가 양도차익 > 실지양도가액 1억5천만 원)을 그대로 옮기면 CeilingExceeded w가 성립해 규칙은 Unlawful w를 내고, 허용 목표 ¬ CeilingExceeded w는 인정사실과 모순된다. 한도 안으로 줄인 처분과 한도를 넘긴 처분을 규칙이 가르지 못한다. 기준의 선택(기준시가)이 적법하다는 점은 쟁점 1에서 증명했으므로 여기서 Lawful w를 되풀이해 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "기준시가에 의하여 산출한 이 사건 부동산의 양도차익이 실지양도가액을 초과한다는 이유로" -/
  f1 : ∃ g p, w.standardGain = some g ∧ w.transferPrice = some p ∧ p < g
  /-- [s8] 원문: "소외인에게 대금 1억5천만 원에 매도하고" -/
  f2 : w.transferPrice = some 150000000
  /-- [s8] 원문: "이 사건 부동산의 양도가액 및 취득가액을 기준시가에 의하여 결정한 조치" -/
  f3 : w.assessed = .standard

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    standardGain := some 150000001
    transferPrice := some 150000000 }

theorem consistent : Findings model := by
  exact ⟨⟨150000001, 150000000, rfl, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C92Nu15352
