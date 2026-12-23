import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2010-02-11 선고 2007두17373 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-11_2007두17373.md` (sha256 `f005415dfcb50ac1…`).
문장 대장: `docs/acq10/ledger/2007두17373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2007Du17373

namespace I1

/-!
## 쟁점 2007두17373-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 처분이 충당금 상당액을 과세표준에 넣었다는 문장이 없고(costInBase. 처분 내용을 적은 문장 자체가 없다), 이 사건 아파트의 취득시기를 말하는 문장도 없어 공사대금 지급이 취득시기 이전이라는 점(costBeforeAcq)을 옮길 수 없다. 문제된 금액이 도급 공사대금의 일부라서 포함 근거(직접비용)가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 7843
  /-- [m1] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s9] 원문: "주택신축판매 및 개량업 등을 영위하는 회사인 원고" -/
  f3 : w.acquirerCorp = some true
  /-- [s9] 원문: "이 사건 아파트’라 한다)을 신축하는 공사에 관하여 롯데건설 주식회사(이하 ‘롯데건설’이라 한다)와 공사대금을 138,152,982,803원으로 하는 공사도급계약을 체결하였다가" -/
  f4 : w.cause = some .construction
  /-- [s9] 원문: "원고 법인장부의 외주비 계정과 공사원가명세서에는 원고가 2002. 1. 1.부터 2004. 6. 29.까지 롯데건설에게 위 변경된 공사대금 134,887,010,016원 전액을 지급한 것으로 기재되어 있는데" -/
  f5 : w.corpBooks = some true
  /-- [s9] 원문: "원고가 롯데건설에게 지급한 위 공사대금 중 위 각 충당금 상당액" -/
  f6 : w.costKind = some .price

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ g, CostGroundMet w g := by
  exact ⟨.direct, Or.inl hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    decreeBefore := some 21975
    acquirerCorp := some true
    cause := some .construction
    corpBooks := some true
    costKind := some .price }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2007Du17373
