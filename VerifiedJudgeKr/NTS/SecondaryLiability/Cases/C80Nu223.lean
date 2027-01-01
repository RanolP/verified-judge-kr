import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1982-05-11 선고 80누223 (행정처분취소·과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-05-11_80누223.md` (sha256 `3c3e6db60e0ca80a…`).
문장 대장: `docs/nts39/ledger/80누223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C80Nu223

namespace I2

/-!
## 쟁점 80누223-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s12] 원문: "위 납세의무 성립일 현재, 원고는 위 회사의 과점주주가 아니었음으로 원고를 위 가산세에 대한 제2차 납세의무자로 지정한 처분은 위법하다고 하지 않을 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 회사의 총 주식 30,000주(1주당 액면 1,000원)중 원고가 10,000주" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "위 소득금액 변동통지가 있은 1977.9.에는" -/
  f2 : ∃ d, w.incomeNotice = some d ∧ 19770901 ≤ d
  /-- [s11] 원문: "위 회사의 총 주식 30,000주(1주당 액면 1,000원)중 원고가 10,000주, 원고의 처인 소외 1이 4,000주, 그 동생 소외 2가 3,500주를 소유하고 있었으나, 1977.3.21 위 소외 2가 그 소유주식 전부를 타에 처분한" -/
  f3 : w.holders = [{ rel := .self, bp := 3333 }, { rel := .spouse, bp := 1333 }, { rel := .other, bp := 1167, status := .sold 19770321 }]
  /-- [s11] 원문: "1977.11.13 원고를 위 가산세에 대한 제2차 납세의무자로 지정하여 이를 부과 고지하였고" -/
  f4 : w.noticeDate = 19771113

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  intro hl
  obtain ⟨d, hd, hge⟩ := hf.f2
  have hacc := hl.2.2.2.2.1.2.1 _ hd
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_filter w (fun h => decide (h.bp ≠ 1167)) ?_ ?_) hl.2.2.2.1
  · intro h hh hc
    rw [hf.f3] at hh
    simp at hh
    rcases hh with rfl | rfl | rfl
    · decide
    · decide
    · exact absurd hc (not_counts_of_sold w _ _ rfl (by rw [hacc]; exact Nat.lt_of_lt_of_le (by decide) hge))
  · simp [hf.f3, bpSum, ThresholdMet]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    accrualDate := 19770901
    incomeNotice := some 19770901
    noticeDate := 19771113
    holders := [{ rel := .self, bp := 3333 }, { rel := .spouse, bp := 1333 }, { rel := .other, bp := 1167, status := .sold 19770321 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C80Nu223
