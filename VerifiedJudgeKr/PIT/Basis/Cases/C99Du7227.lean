import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-04-11 선고 99두7227 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-04-11_99두7227.md` (sha256 `aac090ef302ce384…`).
문장 대장: `docs/pit96/ledger/99두7227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C99Du7227

namespace I1

/-!
## 쟁점 99두7227-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 판결문(판례내용)은 법리(s8)와 '같은 취지의 원심 판단은 정당하다'(s9)는 문장뿐이다. 과세관청이 쓴 기준, 양도한 자산, 원고의 신고 내용, 신고한 가액이 실지거래가액으로 확인되지 않았다는 사실인정·판단 구절이 하나도 없다. 피고(세무서장)의 상고가 기각되었다는 점에서 결론을 unlawful로 적었으나, 원심 판단의 내용도 판결문에 없다. 적용 시행령이 구 시행령 제170조 제4항인 시기라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항 제3호" -/
  f2 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Dec1996Off w ∧ LawLacks w 6051 20000101 := by
  exact ⟨by simp [Dec1996Off, Lacks, hf.f4, hf.f2], by simp [LawLacks, Lacks, hf.f3, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C99Du7227
