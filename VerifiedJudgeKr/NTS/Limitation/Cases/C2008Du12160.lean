import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2010-09-30 선고 2008두12160 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-30_2008두12160.md` (sha256 `b510050a3b82d670…`).
문장 대장: `docs/nts26/ledger/2008두12160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2008Du12160

namespace I1

/-!
## 쟁점 2008두12160-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 1998년 귀속 종합소득세의 과세표준신고기한이나 기산일을 날짜로 말한 구절이 판결문에 없다("위 각 종합소득세를 부과할 수 있는 날로부터 그 부과제척기간인 7년 이내"라고만 한다). 세법별 신고기한 계산은 규칙에 없어 기산일을 정할 수 없다. 기산일이 1995. 1. 1. 이후이고 처분일이 그로부터 7년 안이면 기간 안이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2006. 5. 22. 1998년 귀속 종합소득세를" -/
  f1 : w.tax = .income
  /-- [s10] 원문: "2006. 5. 22. 1998년 귀속 종합소득세를" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고 1과 망인에게 2006. 5. 22. 1998년 귀속 종합소득세를" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2006. 5. 22. 1998년 귀속 종합소득세를" -/
  f4 : w.assessed = 20060522
  /-- [s10] 원문: "그에 따른 종합소득과세표준 및 세액을 전혀 신고하지 않은 사실" -/
  f5 : w.filedInTime = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "법정신고기간 내에 과세표준신고서가 제출되지 않은 경우에는 국세기본법 제26조의2 제1항 제2호가 적용되므로" -/
  a1 : NonFiling w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, StartsOn w d → 19950101 ≤ d → w.assessed < d + 70000 → Within w := by
  intro d hs h95 h7
  have _ := hf.f5
  exact within_of_seven w d hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f6]) ha.a1 h7

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20060522
    filedInTime := false }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨by simp [NonFiling, FilingExcused, model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두12160-2 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 1999년 귀속 종합소득세의 과세표준신고기한이나 기산일을 날짜로 말한 구절이 판결문에 없다("위 각 종합소득세를 부과할 수 있는 날로부터 그 부과제척기간인 7년 이내"라고만 한다). 세법별 신고기한 계산은 규칙에 없어 기산일을 정할 수 없다. 기산일이 1995. 1. 1. 이후이고 처분일이 그로부터 7년 안이면 기간 안이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2006. 6. 21. 1999년 귀속 종합소득세를" -/
  f1 : w.tax = .income
  /-- [s10] 원문: "2006. 6. 21. 1999년 귀속 종합소득세를" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고 1과 망인에게 2006. 5. 22. 1998년 귀속 종합소득세를, 2006. 6. 21. 1999년 귀속 종합소득세를 각 부과하는 이 사건 처분을 한 사실" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2006. 6. 21. 1999년 귀속 종합소득세를" -/
  f4 : w.assessed = 20060621
  /-- [s10] 원문: "그에 따른 종합소득과세표준 및 세액을 전혀 신고하지 않은 사실" -/
  f5 : w.filedInTime = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "법정신고기간 내에 과세표준신고서가 제출되지 않은 경우에는 국세기본법 제26조의2 제1항 제2호가 적용되므로" -/
  a1 : NonFiling w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, StartsOn w d → 19950101 ≤ d → w.assessed < d + 70000 → Within w := by
  intro d hs h95 h7
  have _ := hf.f5
  exact within_of_seven w d hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f6]) ha.a1 h7

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20060621
    filedInTime := false }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨by simp [NonFiling, FilingExcused, model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2008Du12160
