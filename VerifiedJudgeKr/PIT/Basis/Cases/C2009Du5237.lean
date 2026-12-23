import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2010-04-29 선고 2009두5237 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2009두5237.md` (sha256 `51680dfe9a0c029f…`).
문장 대장: `docs/pit96/ledger/2009두5237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2009Du5237

namespace I1

/-!
## 쟁점 2009두5237-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s22] 원문: "이러한 원심판결에는 이 사건 단서 규정의 적용요건 및 양도소득과세표준 확정신고의 효력 등에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 판결문에 이 사건의 인정사실 문장이 없다. 원고가 실지거래가액으로 예정신고한 뒤 확정신고기한 안에 기준시가로 확정신고했다는 점은 법리 문장(s20)과 원심의 이유를 일반적인 말("양도자가 … 납세자가 … 하였다고 하더라도")로 옮긴 구절(s22)에만 있고, 법원이 원고에 관해 인정한 사실로 적혀 있지 않다. 자산의 종류, 양도일도 없다. Unlawful w에는 거래 사유가 없다는 점(¬ DealGround w)도 필요한데 그 구절도 없다. 대법원은 법리오해로 파기환송했다. 확정신고가 기준시가 신고이면(w.final = .standard) 신고 사유가 없다는 조건문만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고가 확인된 실지거래가액에 의하여 양도소득과세표준과 세액을 산정하여 한 이 사건 처분" -/
  f1 : w.assessed = .actual
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7837
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.final = .standard → ¬ FilingGround w := by
  intro hfin g
  cases g with
  | docs hB _ _ _ =>
    have h := hB.2
    simp [Dec1996Off, Lacks, hf.f4, hf.f5, hf.f6] at h
  | filed94 hB _ _ _ =>
    have h := hB.2
    simp [Dec1996Off, Lacks, hf.f4, hf.f5, hf.f6] at h
  | filed96 hC _ _ =>
    have h := hC.2.2
    simp [LawLacks, Lacks, hf.f3, hf.f2, hf.f7] at h
  | filed00 _ he _ =>
    simp [EffectiveActualFiling, hfin] at he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    lawBefore := some 7837 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2009Du5237
