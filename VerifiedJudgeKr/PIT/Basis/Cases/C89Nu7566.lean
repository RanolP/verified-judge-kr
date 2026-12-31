import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-02-13 선고 89누7566 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누7566.md` (sha256 `6d9055be1accb57d…`).
문장 대장: `docs/pit96/ledger/89누7566.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu7566

namespace I1

/-!
## 쟁점 89누7566-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "피고가 실사에 의하여 확인되는 취득 및 양도당시의 실지거래가액에 따라 이 사건 양도차익을 산출한 것이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): Lawful w(실지거래가액 과세)와 DealKind w는 모두 기준시가 원칙 시기(StdEra w)를 요구한다. 판결문에는 양도일이 없고 소득세법에는 개정 표기가 없어(시행령에만 '대통령령 제12767호로 개정되기 전의 것' 표기가 있다) 1983. 1. 1. 이후 양도분이라는 점을 세울 수 없다. 나머지 요건(법인과의 거래에서 실지거래가액 확인, 양쪽 실지거래가액 확인, 제12767호 전 시행령, 투기성 제외 사유 없음)은 사실에서 끌어내어 'StdEra w → Lawful w'를 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 실사에 의하여 확인되는 취득 및 양도당시의 실지거래가액에 따라 이 사건 양도차익을 산출한 것" -/
  f1 : w.assessed = .actual
  /-- [s9] 원문: "실사에 의하여 확인되는 취득 및 양도당시의 실지거래가액" -/
  f2 : ∃ p, w.transferPrice = some p
  /-- [s9] 원문: "실사에 의하여 확인되는 취득 및 양도당시의 실지거래가액" -/
  f3 : ∃ a, w.acqPrice = some a
  /-- [s8] 원문: "원고가 이 사건 부동산을 사회복지법인인 동방아동복지회에 양도하고" -/
  f4 : w.transferredTo = .corporation
  /-- [s9] 원문: "원고가 비록 이 사건 자산양도차익예정신고 및 확정신고를 하지 아니하였더라도" -/
  f5 : w.prelim = .none
  /-- [s9] 원문: "원고가 비록 이 사건 자산양도차익예정신고 및 확정신고를 하지 아니하였더라도" -/
  f6 : w.final = .none
  /-- [s8] 원문: "이 사건 부동산" -/
  f7 : w.asset = .realty
  /-- [m1] 원문: "소득세법시행령 (1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제1항, 제170조 제4항 제1호" -/
  f8 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.decreeAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w → Lawful w := by
  intro hS
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f10, hf.f8]⟩
  have hL : DecLacks w 12767 19890801 := by simp [DecLacks, Lacks, hf.f9, hf.f8]
  simp only [Lawful, hf.f1]
  refine Or.inr (Or.inr ⟨hS, Or.inr ⟨⟨.public hB hL (Or.inr ⟨by simp [hf.f4], hf.f2⟩), fun _ => Or.inl ⟨hf.f2, hf.f3⟩⟩, ?_⟩⟩)
  intro ⟨_, hH, _⟩
  simp [DecHas, Has, hf.f9, hf.f8, hf.f11] at hH

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    transferPrice := some 1
    acqPrice := some 1
    transferredTo := .corporation
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨1, rfl⟩, ⟨1, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu7566
