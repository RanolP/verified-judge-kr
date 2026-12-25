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
[s11] 원문: "면제대상에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: coreInsurance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "'보험업'의 관련업무에 불과한 조사업무를 주된 사업으로 하는 원고" -/
  f1 : w.activity = .insuranceInvestigation
  /-- [s10] 원문: "원고는 '보험업'의 부수적인 용역에 불과한 보험조사용역을 주된 사업으로 하고 있고" -/
  f2 : w.suppliesMain = false
  /-- [s7] 원문: "1991년 제1기분부터 1994년 제2기분까지 보험조사용역 매출액에 대한 부가가치세를 부과하고" -/
  f3 : ∃ d, w.supplyDate = some d ∧ d < 20020101
  /-- [s7] 원문: "1990년말경부터" -/
  f4 : ∃ d, w.serviceStartDate = some d ∧ d < 20020101

theorem holding (w : World) (hf : Findings w) : ¬ CoreFinance w ∧ ¬ Incidental w := by
  have h : ¬ StartedFrom2002 w := by
    obtain ⟨d, hd, hlt⟩ := hf.f4
    rintro ⟨_, ⟨e, he, hle⟩ | ⟨hn, _⟩⟩
    · rw [hd] at he; cases he; exact absurd (Nat.lt_of_lt_of_le hlt hle) (Nat.lt_irrefl _)
    · rw [hd] at hn; cases hn
  simp [CoreFinance, Incidental, hf.f1, hf.f2, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .insuranceInvestigation
    supplyDate := some 19910101
    serviceStartDate := some 19901231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C98Du1192
