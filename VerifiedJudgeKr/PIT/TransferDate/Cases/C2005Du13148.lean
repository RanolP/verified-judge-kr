import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2007-06-15 선고 2005두13148 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-15_2005두13148.md` (sha256 `e840dbdad1eb929e…`).
문장 대장: `docs/pit98/ledger/2005두13148.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2005Du13148

namespace I1

/-!
## 쟁점 2005두13148-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s19] 원문: "이와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m4] 원문: "구 소득세법 시행령(1998. 4. 1. 대통령령 제15747호로 개정되기 전의 것) 제162조 제1항 제3호" -/
  f2 : w.decreeBefore = some 15747
  /-- [s19] 원문: "망인은 이 사건 시설물을 세법상 취득하였다고 할 것" -/
  f3 : w.acquisition = true
  /-- [s17] 원문: "확정장기할부판매계약을 체결한 사실" -/
  f4 : w.kind = .sale
  /-- [s17] 원문: "망인이 1996. 4. 9. 주식회사 산업렌탈과 사이에" -/
  f5 : w.contract = some 19960409
  /-- [s19] 원문: "첫 회 할부금을 지급한 1996. 4. 9." -/
  f6 : w.firstPart = some 19960409
  /-- [s17] 원문: "제1회부터 제6회까지는 각 195,809,900원씩, 제7회부터 제60회까지는 각 299,245,100원씩, 제61회는 1,301,062,400원을 지급" -/
  f7 : w.nInst = some 61

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "구 소득세법 시행규칙 제78조 제3항 소정의 장기할부조건부 판매계약에 해당하고" -/
  a1 : Installment w 19960409

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : At w .firstPart := by
  exact (Timing.instFirst 19960409 (Or.inl (by simp [decreeLacks, hf.f2])) ha.a1 hf.f6).toAt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 15747
    acquisition := true
    contract := some 19960409
    firstPart := some 19960409
    nInst := some 61
    lastDue := some 20010409 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · refine ⟨⟨by simp [model, World.base], by simp [decreeAllows, model, World.base], Or.inl (by decide)⟩, Or.inr (Or.inr (Or.inl ⟨⟨by simp [decreeAllows, model, World.base], Or.inl (by decide)⟩, Or.inl (by simp [decreeLacks, model, World.base]), by simp [InstCount, model, World.base], by simp [InstSpan, model, World.base]⟩))⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2005Du13148
