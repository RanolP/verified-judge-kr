import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1998-07-10 선고 97누10895 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누10895.md` (sha256 `40a2044b29322c0b…`).
문장 대장: `docs/pit96/ledger/97누10895.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C97Nu10895

namespace I3

/-!
## 쟁점 97누10895-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s19] 원문: "원고 주장의 서면을 과세표준확정신고서에 해당하는 것으로 볼 수 없다고 한 원심의 판단은 정당하고"

**미증명** (no_facts): 1994년 양도분의 신고 사유(구 시행령 제170조 제4항 제3호, 대통령령 제14083호)는 예정신고 또는 확정신고를 실지거래가액으로 했는지에 달려 있다. 판결문은 원고 주장의 서면이 확정신고서가 아니라는 판단만 적고, 자산양도차익 예정신고를 했는지(w.prelim)는 말하지 않는다. 그래서 ¬ FilingGround w와 Lawful w를 증명할 수 없다. 실지거래가액 예정신고가 없었다면 기준시가 과세가 적법하다는 조건문을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "1994. 12. 26. 그 중 16670분의 8335 지분을 대금 21,004,200원에 양도한 사실" -/
  f1 : w.transferDate = some 19941226
  /-- [s22] 원문: "이 사건 토지를 대금 21,004,200원에 취득하고" -/
  f2 : w.asset = .realty
  /-- [s22] 원문: "원고가 1989. 10. 18. 이 사건 토지를 대금 21,004,200원에 취득하고" -/
  f3 : w.acqDate = some 19891018
  /-- [s22] 원문: "그 중 16670분의 8335 지분을 대금 21,004,200원에 양도한 사실" -/
  f4 : w.transferPrice = some 21004200
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호" -/
  f5 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항 제3호" -/
  f6 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s23] 원문: "기준시가에 기초하여 산출한 총결정세액(부과처분 세액)" -/
  f8 : w.assessed = .standard

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고 주장의 서면을 과세표준확정신고서에 해당하는 것으로 볼 수 없다고 한 원심의 판단은 정당하고" -/
  a1 : w.final ≠ .actual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraB w ∧ DecHas w 14083 19940101 ∧ ¬ PublicGround w ∧ (w.prelim ≠ .actual → Lawful w) := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩
  have hP : ¬ PublicGround w := not_public_of_date w 19941226 hf.f1 (by decide)
  refine ⟨hB, by simp [DecHas, Has, hf.f1], hP, fun hp => ?_⟩
  simp only [Lawful, hf.f8]
  refine Or.inl ⟨hS, ?_, not_binds w (fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1] at h2) (Or.inl (by simp [DecLacks, Lacks, hf.f1]))⟩
  intro g
  cases g with
  | docs _ hl _ _ => simp [DecLacks, Lacks, hf.f1] at hl
  | filed94 _ _ hfa _ => exact hfa.elim hp ha.a1
  | filed96 hC _ _ => have := hC.2.1; simp [Dec1996, hf.f7, DecHas, Has, hf.f1] at this
  | filed00 hD _ _ => have := hD.2; simp [LawHas, Has, hf.f1] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19941226
    acqDate := some 19891018
    transferPrice := some 21004200
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C97Nu10895
