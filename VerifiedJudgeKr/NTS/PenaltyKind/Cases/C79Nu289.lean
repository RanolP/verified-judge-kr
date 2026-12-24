import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1980-12-23 선고 79누289 (행정처분취소,법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-12-23_79누289.md` (sha256 `c97585eb781ee864…`).
문장 대장: `docs/nts47/ledger/79누289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C79Nu289

namespace I1

/-!
## 쟁점 79누289-1 — hold-out(사후 검증)

법원의 결론: 적법
[s21] 원문: "이와 같은 취지에서 한 원심의 판단은 정당하다"

**미증명** (no_facts): 원고가 과세표준을 과소신고한 사실과 그 사업연도(1975. 1. 1. 이후인지)가 판결문에 없다. s21은 "과소신고 하였다면"이라는 가정이다.
-/

end I1

namespace I2

/-!
## 쟁점 79누289-2 — hold-out(사후 검증)

법원의 결론: 위법
[s32] 원문: "지급보고서 제출의무가 면제되어 가산세를 부과할 수 없는 부분에 해당한다"

이 판결이 스스로 세운 법리로 증명함: reportDutyAbolished
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "지급보고서 미제출 가산세금" -/
  f1 : w.kind = some .paymentReport

theorem holding (w : World) (hf : Findings w) : ∀ d, 19770701 ≤ d → ¬ ReportPenaltyAt w d := by
  intro d hd h
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h.2 hd)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .paymentReport }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 79누289-3 — hold-out(사후 검증)

법원의 결론: 위법
[s39] 원문: "원고 법인에 대하여 법인세 가산세만을 떼어 부과할 수 없다"

**미증명** (no_facts): 문제된 법인세 가산세의 종류와 발생일(귀속 사업연도, 1975. 5. 1. 전인지)이 판결문에 없다.
-/

end I3

end VJK.NTS.PenaltyKind.Cases.C79Nu289
