import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-06-25 선고 93누5857 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-25_93누5857.md` (sha256 `160080485addfe78…`).
문장 대장: `docs/pit96/ledger/93누5857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu5857

namespace I1

/-!
## 쟁점 93누5857-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "이 사건 임야의 거래에 대하여 실지거래가액에 의하여 세액을 산정하여 한 이 사건 부과처분을 지지한 원심판결은 정당하고"

**미증명** (no_facts): Lawful w(실지거래가액 과세)에는 DealKind.specUnfair가 필요하고, 구 시행령 제170조 제4항 제2호 (마)목은 '국세청장이 정한 일정규모 이상의 부동산'(w.largeScale)을 요건으로 한다. 판결문은 관계법령 위반에 해당한다고만 판단했고 이 사건 임야가 그 규모 기준 이상이라는 구절이 없다. 시기, 양쪽 실지거래가액의 확인, 관계법령 위반, 투기성 없는 거래로 제외되지 않는다는 점은 전제에 있어, 규모 요건만 있으면 Lawful w가 나온다는 것을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1990.6.9.경 소외 2 외 4인에게 금 250,000,000원에 매도하였는데" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19900101 ≤ d ∧ d ≤ 19901231
  /-- [s8] 원문: "이 사건 임야" -/
  f2 : w.asset = .realty
  /-- [s8] 원문: "1990.6.9.경 소외 2 외 4인에게 금 250,000,000원에 매도하였는데" -/
  f3 : w.transferPrice = some 250000000
  /-- [s8] 원문: "소외 1과 공동으로 이 사건 임야를 금 6,978,000원에 취득하였다가" -/
  f4 : w.acqPrice = some 6978000
  /-- [s8] 원문: "실지거래가액에 의하여 이 사건 부과처분을 한 사실" -/
  f5 : w.assessed = .actual
  /-- [s8] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제170조 제4항 제2호 (마)목" -/
  f6 : w.decreeBefore = some 13194
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s8] 원문: "원고들이 1989.5.17. 소외 1과 공동으로 이 사건 임야를 금 6,978,000원에 취득하였다가" -/
  f8 : w.acqDate = some 19890517

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "“부동산을 양도함에 있어서 관계법령에 위반한 경우”에 해당한다 할 것이며" -/
  a1 : w.unfairMeans
  /-- [s10] 원문: "이 사건 임야의 거래가 투기성이 없는 것이라고 인정할 만한 자료가 없다" -/
  a2 : ¬ w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.largeScale → Lawful w := by
  intro hL
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩
  have hH : DecHas w 12767 19890801 := by simp only [DecHas, Has, hd]; omega
  simp only [Lawful, hf.f5]
  have hF : Found w := ⟨⟨250000000, hf.f3⟩, ⟨6978000, hf.f4⟩⟩
  have hG : DealGround w := ⟨.specUnfair hB hH hL ha.a1, fun _ => Or.inl hF⟩
  have hE : ¬ DealExcluded w := fun h => ha.a2 h.2.2
  exact Or.inr (Or.inr ⟨hS, Or.inr ⟨hG, hE⟩⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19900609
    acqDate := some 19890517
    transferPrice := some 250000000
    acqPrice := some 6978000
    assessed := .actual
    decreeBefore := some 13194
    unfairMeans := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19900609, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu5857
