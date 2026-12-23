import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1969-07-08 선고 68누208 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1969-07-08_68누208.md` (sha256 `4963854e50158357…`).
문장 대장: `docs/acq10/ledger/68누208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C68Nu208

namespace I1

/-!
## 쟁점 68누208-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s10] 원문: "그 초과 부분에 대하여 다시 취득세를 부과하지 못한다고 보는 것이 타당할 것이므로"

**미증명** (no_facts): 1964년 당시 제5항에도 국가 등으로부터의 취득·수입·공매 사유가 있었는데, 판결문에 이 사건 매수가 그런 취득이 아니라는 구절이 없어 제5항 사유가 없다(¬ Para5)는 것을 끌어낼 수 없다. 법원은 제5항을 판단하지 않고 제2항 단서대로 한 번 부과한 뒤에는 초과 부분에 다시 부과하지 못한다고만 했으므로 사유 하나짜리 목표(ActualBarredOn)도 쓰지 않았다. 사실상의 취득가격을 기준으로 한 부과라는 점, 신고가 없어 제2항으로는 시가표준액에 의한다는 점, 취득일로 보아 1966. 8. 3. 이후에 생긴 사유들은 적용되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "원고는 1964.11경에 본건 부동산을 매수한 후" -/
  f2 : 19641101 ≤ w.acqDate ∧ w.acqDate ≤ 19641130
  /-- [s9] 원문: "원고는 1964.11경에 본건 부동산을 매수한 후" -/
  f3 : w.cause = some .sale
  /-- [s9] 원문: "그 취득 신고를 하지 않은 까닭에" -/
  f4 : w.filed = some false
  /-- [s10] 원문: "지방세법 111조 2항 단서에 따라 그 취득세부과 표준액을 8,094,000원으로 사정하고" -/
  f5 : w.standardAmt = some 8094000
  /-- [s10] 원문: "그 실취득 가격이 2,797만원이라 위 과세표준액보다 많다 하여 그 초과 부분에 해당한 취득세로서 다시 원고에게 397,520원을 부과하였다는 것인 바" -/
  f6 : w.basis = some .actual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldRegime w ∧ w.basis = some .actual ∧ Para2Base w .standard ∧ ¬ GroundMet w .corpAcquirer ∧ ¬ GroundMet w .judgment ∧ ¬ GroundMet w .corpBooks ∧ ¬ GroundMet w .deed ∧ ¬ GroundMet w .report := by
  have hd := hf.f2
  have key : ∀ a d, 19660803 ≤ d → ¬ lawOn w a d := by
    intro a d hle h
    simp only [lawOn, hf.f1] at h
    exact absurd (Nat.le_trans (Nat.le_trans hle h) hd.2) (by decide)
  refine ⟨?_, hf.f6, Or.inl hf.f4, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [OldRegime, lawOff, hf.f1]
    exact Nat.lt_of_le_of_lt hd.2 (by decide)
  · exact fun h => key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1
  · intro h
    rcases h with h | h | h <;> exact key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19641115
    cause := some .sale
    filed := some false
    standardAmt := some 8094000
    basis := some .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C68Nu208
