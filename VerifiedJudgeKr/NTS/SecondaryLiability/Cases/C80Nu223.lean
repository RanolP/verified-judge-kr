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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 회사의 총 주식 30,000주(1주당 액면 1,000원)중 원고가 10,000주" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "위 회사의 총 주식 30,000주(1주당 액면 1,000원)중 원고가 10,000주, 원고의 처인 소외 1이 4,000주, 그 동생 소외 2가 3,500주를 소유하고 있었으나, 1977.3.21 위 소외 2가 그 소유주식 전부를 타에 처분한 결과 위 소득금액 변동통지가 있은 1977.9.에는" -/
  f2 : w.holders = [{ rel := .self, bp := 3333 }, { rel := .spouse, bp := 1333 }]
  /-- [s11] 원문: "1977.11.13 원고를 위 가산세에 대한 제2차 납세의무자로 지정하여 이를 부과 고지하였고" -/
  f3 : w.noticeDate = 19771113

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 재산으로 위 가산세에 충당하여도 부족하자" -/
  a1 : w.insufficient

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_total w ?_)
  simp [hf.f2, bpSum, ThresholdMet]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 3333 }, { rel := .spouse, bp := 1333 }]
    noticeDate := 19771113
    insufficient := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C80Nu223
