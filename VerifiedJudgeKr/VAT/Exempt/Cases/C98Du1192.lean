import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2000-12-26 선고 98두1192 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-12-26_98두1192.md` (sha256 `d47b8c5750ed4cdb…`).
문장 대장: `docs/vat26/ledger/98두1192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C98Du1192

namespace I1

/-!
## 쟁점 98두1192-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s10] 원문: "원고는 시행령 제33조 제2항의 면세대상에도 해당하지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: coreInsurance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피보험자 선택을 위한 보험계약 조사 및 보험금 지급을 위한 보험사고 조사의 용역" -/
  f1 : w.activity = .insuranceInvestigation
  /-- [s7] 원문: "원고가 1990년말경부터 소외 삼성생명보험 주식회사에게 보험에 관한 업무 중" -/
  f2 : w.suppliesMain = false
  /-- [s7] 원문: "1991년 제1기분부터 1994년 제2기분까지 보험조사용역 매출액에 대한 부가가치세를 부과하고" -/
  f3 : ∃ d, w.supplyDate = some d ∧ d < 20020101
  /-- [s7] 원문: "1990년말경부터" -/
  f4 : ∃ d, w.serviceStartDate = some d ∧ d < 20020101
  /-- [s10] 원문: "보험조사용역을 주된 사업으로 하고 있고" -/
  f5 : w.sideOfMainBusiness = some false

theorem holding (w : World) (hf : Findings w) : ¬ CoreFinance w ∧ ¬ SideFinance w ∧ ¬ Incidental w := by
  have h : ¬ StartedFrom2002 w := by
    obtain ⟨d, hd, hlt⟩ := hf.f4
    rintro ⟨_, ⟨e, he, hle⟩ | ⟨hn, _⟩⟩
    · rw [hd] at he; cases he; exact absurd (Nat.lt_of_lt_of_le hlt hle) (Nat.lt_irrefl _)
    · rw [hd] at hn; cases hn
  simp [CoreFinance, SideFinance, Incidental, hf.f1, hf.f2, hf.f5, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .insuranceInvestigation
    supplyDate := some 19910101
    serviceStartDate := some 19901231
    sideOfMainBusiness := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C98Du1192
