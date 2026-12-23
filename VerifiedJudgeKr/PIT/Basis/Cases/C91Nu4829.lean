import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-12-24 선고 91누4829 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-24_91누4829.md` (sha256 `41f24d05f5f33610…`).
문장 대장: `docs/pit96/ledger/91누4829.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C91Nu4829

namespace I1

/-!
## 쟁점 91누4829-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "원심판결에는 소득세법시행령 제170조 제4항 제2호 (마)목에 관한 해석을 잘못한 위법이 있다고 보아야 할 것이고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 피고가 실지거래가액으로 과세했다는 구절이 없다(원심이 실지거래가액으로 산정하여야 한다고 판단했다는 구절뿐이다). 또 기준이 실지거래가액이라 해도 신고 사유가 없다는 구절(신고 여부)과 제2호의 다른 목(미등기, 재무부령 기준)에 해당하지 않는다는 구절이 없어 ¬ FilingGround w, ¬ DealKind w를 세울 수 없다. 대법원이 판단한 (마)목과, 날짜에서 나오는 다목(1년 이내 양도) 불해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1989. 9. 28. 양도하였는데" -/
  f1 : w.transferDate = some 19890928
  /-- [s7] 원문: "이 사건 토지들을 1987. 9. 23. 부터 1988. 9. 15.까지 사이에 취득하여" -/
  f2 : ∃ a, w.acqDate = some a ∧ 19870923 ≤ a ∧ a ≤ 19880915
  /-- [s7] 원문: "이 사건 토지들을" -/
  f3 : w.asset = .realty
  /-- [s7] 원문: "소득세법시행령(1989. 8. 1. 대통령령제12767호로 개정된 것, 이하 같다)" -/
  f4 : w.decreeAsOf = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "국토이용관리법 소정의 신고구역안에 있는 토지의 취득가액을 실지거래가액보다 낮은 금액으로 거래계약 신고를 한 경우를 투기거래로 보아 실지거래가액에 의하여 양도소득세를 과세하고저 한 취지라고 해석할 수 없다" -/
  a1 : ¬ w.unfairMeans

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraB w ∧ DecHas w 12767 19890801 ∧ ¬ WithinYear w ∧ ¬ w.unfairMeans := by
  obtain ⟨a, hacq, h1, h2⟩ := hf.f2
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f3⟩
  refine ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f4]⟩, by simp [DecHas, Has, hf.f1], ?_, ha.a1⟩
  intro ⟨a2, t, e1, e2, _, h4⟩
  rw [hacq] at e1; rw [hf.f1] at e2
  cases e1; cases e2
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890928
    acqDate := some 19880915
    decreeAsOf := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19880915, rfl, by decide, by decide⟩, rfl, rfl, rfl⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C91Nu4829
