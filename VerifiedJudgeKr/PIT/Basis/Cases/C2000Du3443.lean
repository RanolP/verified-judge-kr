import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2002-06-28 선고 2000두3443 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-28_2000두3443.md` (sha256 `eeb22eb7b3ec87cf…`).
문장 대장: `docs/pit96/ledger/2000두3443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2000Du3443

namespace I1

/-!
## 쟁점 2000두3443-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원심의 사실인정과 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "기준시가를 적용하여 양도소득세를 부과한 이 사건 처분" -/
  f1 : w.assessed = .standard
  /-- [s8] 원문: "판시 각 토지 및 건물의 취득가액과 양도가액" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호" -/
  f3 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항 제3호" -/
  f4 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none
  /-- [s8] 원문: "원고가 양도소득세과세표준확정신고시 제출한 증빙서류" -/
  f6 : w.docsByFinalDeadline = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "각 매매계약서(갑 제7호증, 갑 제8호증)는 이 사건 각 토지 및 건물의 실지거래가액에 관한 신빙성 있는 증빙자료가 되지 못한다고 하여" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f5, hf.f3], by simp [LawLacks, Lacks, hf.f5, hf.f3], Or.inl hf.f2⟩
  have hD : ¬ EraD w := by
    intro h
    have h2 := h.2
    simp [LawHas, Has, hf.f5, hf.f3, hf.f7] at h2
  have hP : ¬ PublicGround w := by
    intro h
    have h2 := h.2.1
    simp [DecLacks, Lacks, hf.f5, hf.f4, hf.f8] at h2
  simp only [Lawful, hf.f1]
  exact Or.inl ⟨hS, not_filing_of_not_confirmed w hD ha.a1, hP⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    docsByFinalDeadline := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두3443-2 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원심의 사실인정과 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 소송과정에 있어서도 이 사건 각 토지 및 건물의 실지양도가액이 확인되지 아니하는 이상" -/
  f1 : w.transferPrice = none

theorem holding (w : World) (hf : Findings w) : ¬ CeilingExceeded w := by
  intro h
  rcases h with ⟨g, p, _, hp, _⟩ | ⟨t, p, a, _, hp, _⟩ <;> simp [hf.f1] at hp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C2000Du3443
