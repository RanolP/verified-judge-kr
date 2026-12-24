import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2008-12-24 선고 2006두4967 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두4967.md` (sha256 `29fbd8ce5a62fedb…`).
문장 대장: `docs/pit20/ledger/2006두4967.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2006Du4967

namespace I1

/-!
## 쟁점 2006두4967-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s15] 원문: "소득세법 제20조 제1항 제1호 (가)목 소정의 근로소득에 해당하지 않는다고 판단하였는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 3개 법인의 주주에 불과한 원고" -/
  f1 : w.laborProvided = some false
  /-- [s14] 원문: "이 사건 3개 법인의 주주에 불과한 원고" -/
  f2 : w.insider = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.disposition = none

theorem holding (w : World) (hf : Findings w) : ¬ EmploymentIncome w := by
  intro h
  rcases h with h | h | h | h | h
  · exact absurd (hf.f1.symm.trans h.1) (by decide)
  · exact absurd (hf.f3.symm.trans h) (by decide)
  · exact absurd (hf.f1.symm.trans h.2.1) (by decide)
  · exact absurd (hf.f2.symm.trans h.1) (by decide)
  · exact absurd (hf.f1.symm.trans h.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some false
    insider := some false
    disposition := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2006Du4967
