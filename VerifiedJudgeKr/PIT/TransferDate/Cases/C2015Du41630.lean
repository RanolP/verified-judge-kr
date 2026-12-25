import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2018-11-09 선고 2015두41630 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-09_2015두41630.md` (sha256 `0ab5ccb7c77b1598…`).
문장 대장: `docs/pit98/ledger/2015두41630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2015Du41630

namespace I1

/-!
## 쟁점 2015두41630-1 — 검증용(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s28] 원문: "위 각 부동산의 양도에 따른 양도소득이 2005년도에 귀속함을 전제로 한 이 사건 처분은 그 자체로 위법하다"

이 판결이 스스로 세운 법리로 증명함: nominee_reg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2006. 12. 30. 법률 제8144호로 개정되기 전의 것) 제88조 제1항(현행 제88조 제1호 참조), 제98조" -/
  f1 : w.lawBefore = some 8144
  /-- [m1] 원문: "구 소득세법 시행령(2008. 2. 29. 대통령령 제20720호로 개정되기 전의 것) 제162조 제1항 제2호" -/
  f2 : w.decreeBefore = some 20720
  /-- [s27] 원문: "위 각 부동산의 양도시기는" -/
  f3 : w.acquisition = false
  /-- [s21] 원문: "자신 소유의 이 사건 각 부동산을 6억 5,000만 원에 매도하되" -/
  f4 : w.kind = .sale
  /-- [s21] 원문: "원고는 2005. 12. 29. 소외 1과 사이에" -/
  f5 : w.contract = some 20051229
  /-- [s21] 원문: "중도금 3억 1,500만 원은 2005. 12. 29.에" -/
  f6 : w.firstPartDue = some 20051229
  /-- [s21] 원문: "잔금 2억 7,000만 원은 2006. 1. 19.에 각 지급" -/
  f7 : w.balanceDue = some 20060119
  /-- [s27] 원문: "소외 1과 대금을 청산하였으므로, 위 각 부동산의 양도시기는 그 대금을 청산한 2006. 1. 20. 무렵" -/
  f8 : ∃ d, w.paid = some d ∧ d / 10000 = 2006
  /-- [s26] 원문: "2005년 귀속 양도소득세 189,809,060원(가산세 포함)을 경정·고지하였다" -/
  f9 : w.premise = some (.inYear 2005)
  /-- [s22] 원문: "2005. 12. 29.과 같은 달 30. 소외 3 명의로 그 소유권이전등기를 마쳤다" -/
  f10 : w.reg = some 20051229

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "3자간 등기명의신탁 약정에 따라 명의수탁자인 소외 3 명의로 그 소유권이전등기를 마쳐준" -/
  a1 : w.regIsNominee = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ (∀ r, ¬ RegBeforePay w r) := by
  refine ⟨?_, ?_⟩
  · obtain ⟨d, hd, hy⟩ := hf.f8
    have h0 : 2006 * 10000 ≤ d := hy ▸ Nat.div_mul_le_self d 10000
    have h1 : 19830101 ≤ d := Nat.le_trans (by decide) h0
    have h2 : ¬ (Premise.inYear 2005).Fits d := by
      intro h
      have h' : d / 10000 = 2005 := h
      rw [hy] at h'
      exact absurd h' (by decide)
    exact (Timing.payment d (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) h1) hd).unlawful hf.f9 h2
  · intro r h
    have := h.2.1
    simp [ha.a1] at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8144
    decreeBefore := some 20720
    contract := some 20051229
    firstPartDue := some 20051229
    balanceDue := some 20060119
    paid := some 20060120
    premise := some (.inYear 2005)
    reg := some 20051229
    regIsNominee := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2015Du41630
