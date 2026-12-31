import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1999-12-28 선고 98두3532 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-28_98두3532.md` (sha256 `c25a116ae3f5785c…`).
문장 대장: `docs/pit96/ledger/98두3532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du3532

namespace I1

/-!
## 쟁점 98두3532-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "원심이 실지거래가액에 의한 양도차익을 산정하여야 한다는 원고의 주장을 배척한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 스스로 기준시가에 의하여 양도차익 예정신고를 하고" -/
  f1 : w.prelim = .standard
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항" -/
  f2 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f3 : w.decreeBefore = some 14083
  /-- [s10] 원문: "이 사건 부동산의 취득 및 양도 당시" -/
  f4 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 양도차익 예정신고를 함에 있어 이 사건 부동산의 취득 및 양도 당시의 실지거래가액을 확인할 수 있는 증빙서류를 제출하였다는 점을 인정할 만한 아무런 증거가 없는" -/
  a1 : w.docsByFinalDeadline = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : StdBasis w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f5, hf.f2, hf.f6], by simp [LawLacks, Lacks, hf.f5, hf.f2, hf.f6], Or.inl hf.f4⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f5, hf.f2, hf.f6] at h2
  refine ⟨hS, ?_, not_binds w hD (Or.inr (by simp [LawLacks, Lacks, hf.f5, hf.f2, hf.f6]))⟩
  intro g
  cases g with
  | docs _ _ hd _ => simp [ha.a1] at hd
  | filed94 _ h _ _ => simp [DecHas, Has, hf.f5, hf.f3, hf.f8] at h
  | filed96 h _ _ => have h' := h.2.1; simp [Dec1996, hf.f7, DecHas, Has, hf.f5, hf.f3, hf.f8] at h'
  | filed00 h _ _ => exact hD h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prelim := .standard
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du3532
