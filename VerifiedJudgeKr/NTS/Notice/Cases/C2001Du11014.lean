import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2004-01-27 선고 2001두11014 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-01-27_2001두11014.md` (sha256 `8ad26d6ab9ec27e9…`).
문장 대장: `docs/ntc9/ledger/2001두11014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2001Du11014

namespace I1

/-!
## 쟁점 2001두11014-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s10] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 법인세 등을 부과하면서" -/
  f1 : w.tax = some .corporate
  /-- [s9] 원문: "과세귀속연도 및 납부할 총세액과 그 산출근거인 과세표준, 세율, 공제세액 등을 기재한" -/
  f2 : .year ∈ w.written
  /-- [s9] 원문: "과세귀속연도 및 납부할 총세액과 그 산출근거인 과세표준, 세율, 공제세액 등을 기재한" -/
  f3 : .base ∈ w.written
  /-- [s9] 원문: "과세귀속연도 및 납부할 총세액과 그 산출근거인 과세표준, 세율, 공제세액 등을 기재한" -/
  f4 : .basis ∈ w.written

theorem holding (w : World) (hf : Findings w) : BasisByTotals w ∧ ((∀ i, Lacks w i → i = .detail) → ¬ Unlawful w) := by
  refine ⟨⟨Or.inr hf.f1, hf.f2, hf.f3, hf.f4⟩, ?_⟩
  rintro h ⟨i, hr, hl, _⟩
  have hi := h i hl
  subst hi
  cases hr with
  | core _ hm _ => exact absurd hm (by decide)
  | incomeBase _ _ hi => rcases hi with hi | hi <;> cases hi
  | localBase _ _ hi => rcases hi with hi | hi <;> cases hi
  | detail ht => simp [hf.f1] at ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    written := [.year, .amount, .base, .rate, .basis] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2001Du11014
