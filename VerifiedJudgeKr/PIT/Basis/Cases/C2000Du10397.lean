import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2002-05-17 선고 2000두10397 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-17_2000두10397.md` (sha256 `71507992e01e1cd6…`).
문장 대장: `docs/pit96/ledger/2000두10397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2000Du10397

namespace I1

/-!
## 쟁점 2000두10397-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "시행령 제166조 제4항 제2호에 해당하지 않는다는 본 결론은 정당하고"

**미증명** (no_facts): 판결문에 과세관청이 쓴 기준(w.assessed), 자산의 종류, 미등기 여부, 단기매매차익 목적 유무, 신고한 가액이 실지거래가액으로 확인되는지를 말하는 구절이 없다. 그래서 Unlawful w도, 제2호 밖의 다른 거래 사유까지 모두 없다는 ¬ DealKind w도 세울 수 없다. 법원이 판단한 것은 제2호(부정한 방법) 하나뿐이다. 구 시행령 제170조 시기와 2000년 이후 시기가 아니라는 점과 부정한 방법이 아니라는 판단만 부분으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "양도자가 양도소득세 과세표준확정신고시 취득 또는 양도 당시의 실지거래가액을 신고함에 있어" -/
  f1 : w.final = .actual
  /-- [m1] 원문: "구 소득세법(1999. 12. 28. 법률 제6051호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 6051
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제166조 제4항 제2호" -/
  f3 : w.decreeBefore = some 16664
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건의 경우는 부동산을 취득 또는 양도하는 경우가 아니라 양도자가 양도소득세 과세표준확정신고시 취득 또는 양도 당시의 실지거래가액을 신고함에 있어 사실과 다른 허위계약서를 증빙서류로 제출한 것에 불과하므로" -/
  a1 : ¬ w.unfairMeans

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ EraB w ∧ ¬ EraD w ∧ ¬ w.unfairMeans := by
  refine ⟨?_, ?_, ha.a1⟩
  · intro h
    have h2 := h.2
    simp [Dec1996Off, Lacks, hf.f5, hf.f3, hf.f7] at h2
  · intro h
    have h2 := h.2
    simp [LawHas, Has, hf.f4, hf.f2, hf.f6] at h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := .actual
    lawBefore := some 6051
    decreeBefore := some 16664 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2000Du10397
