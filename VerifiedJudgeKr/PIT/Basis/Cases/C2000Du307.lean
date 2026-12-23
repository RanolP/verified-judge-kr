import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2001-07-13 선고 2000두307 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-13_2000두307.md` (sha256 `4eea5008a607c4fe…`).
문장 대장: `docs/pit96/ledger/2000두307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2000Du307

namespace I1

/-!
## 쟁점 2000두307-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 법원은 신고한 가액이 실지거래가액으로 확인되지 않으면 기준시가에 의한다는 법리를 말하고 '같은 취지의 원심 판단은 정당'하다고만 했다. 원고가 신고한 가액이 실지거래가액으로 확인되지 않는다는 판단 구절(¬ w.filingConfirmed), 신고의 내용(실지거래가액 신고인지), 과세관청이 쓴 기준(w.assessed)을 말하는 구절이 판결문에 없다. 시행령 제166조 제4항이 적용되는 시기(EraC)라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 소외 1로부터 이 사건 각 토지를 취득하여 소외 2에게 이를 일괄하여 양도하였을 뿐이므로" -/
  f1 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1999. 12. 28. 법률 제6051호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 6051
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제166조 제4항 제3호" -/
  f3 : w.decreeBefore = some 16664
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraC w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f4, hf.f2], by simp [LawLacks, Lacks, hf.f4, hf.f2], Or.inl hf.f1⟩
  have hC : EraC w := ⟨hS, by simp [Dec1996, DecHas, Has, hf.f5, hf.f4, hf.f3], by simp [LawLacks, Lacks, hf.f4, hf.f2]⟩
  exact hC

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6051
    decreeBefore := some 16664 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두307-2 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s16] 원문: "위 시행령의 규정에 따라 실지거래가액에 의하여 양도차익을 산정할 수 있는 경우에 해당한다고 볼 수 없으므로"

**미증명** (no_facts): 법원이 판단한 것은 시행령 제166조 제4항 제2호(부정한 방법) 하나다. 과세관청이 쓴 기준(w.assessed)을 말하는 구절이 없어 Unlawful w를 세울 수 없고, 미등기 여부·취득일과 양도일·단기매매차익 목적 유무를 말하는 구절이 없어 다른 거래 사유까지 없다는 ¬ DealKind w도 세울 수 없다. 시기(EraC)와 부정한 방법이 아니라는 판단만 부분으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 소외 1로부터 이 사건 각 토지를 취득하여 소외 2에게 이를 일괄하여 양도하였을 뿐이므로" -/
  f1 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1999. 12. 28. 법률 제6051호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 6051
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제166조 제4항 제2호" -/
  f3 : w.decreeBefore = some 16664
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 면적의 합계(426㎡ = 287㎡ + 139㎡)가 국세청장이 정하는 위 기준에 해당함이 명백하므로" -/
  a1 : w.largeScale
  /-- [s16] 원문: "기록상 달리 원고가 이 사건 각 토지를 취득하거나 양도함에 있어 허위로 매매계약서를 작성한 것이라는 점을 인정하기에는 미흡한 이 사건에서는" -/
  a2 : ¬ w.unfairMeans

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraC w ∧ ¬ w.unfairMeans := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f4, hf.f2], by simp [LawLacks, Lacks, hf.f4, hf.f2], Or.inl hf.f1⟩
  have hC : EraC w := ⟨hS, by simp [Dec1996, DecHas, Has, hf.f5, hf.f4, hf.f3], by simp [LawLacks, Lacks, hf.f4, hf.f2]⟩
  exact ⟨hC, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6051
    decreeBefore := some 16664
    largeScale := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C2000Du307
