import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2021-02-18 선고 2017두38959 (법인세등부과처분취소[피고 이사회 규정에 의하면 보증행위에 관하여 이사회 결의를 거쳐야 하는데, 피고 대표이사가 이사회 결의를 거치지 않고 원고에게 피고가 甲의 채무를 보증한다는 의미의 확인서를 작성해 준 경우, 원고가 피고를 상대로 위 확인서에 기한 보증채무의 이행을 구한 사안])

원문: precedent-kr `세무/대법원/대법원_2021-02-18_2017두38959.md` (sha256 `5b99fa0748699f43…`).
문장 대장: `docs/nts26/ledger/2017두38959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2017Du38959

namespace I1

/-!
## 쟁점 2017두38959-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s86] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2005 사업연도 법인세. 처분일(2013. 11. 1.)이 기산일부터 10년 안이라는 점을 보이려면 기산일이 필요한데, 판결문에는 2005 사업연도 법인세의 신고기한(또는 사업연도 종료일·기산일)을 날짜로 적은 구절이 없다. 역년 사업연도를 가정해 계산한 날짜는 전제로 쓸 수 없다. 1995. 1. 1. 이후 기산분이면 기간이 10년이라는 점만 부분 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 원심·제1심에도 신고기한, 사업연도 종료일, 기산일 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "법인세의 과세표준과 세액을 경정하면서" -/
  f1 : w.tax = .corporate
  /-- [s24] 원문: "10년의 장기 부과제척기간(2005 사업연도 내지 2007 사업연도)을 적용한 법인세 본세" -/
  f2 : w.levy = .principal
  /-- [s24] 원문: "원고에게 2005 사업연도부터 2010 사업연도까지의 법인세(가산세 포함)를 증액경정ㆍ고지하였다" -/
  f3 : w.liable = .taxpayer
  /-- [s24] 원문: "피고는 2013. 11. 1. 이 사건 지급금액에 관하여" -/
  f4 : w.assessed = 20131101
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s85] 원문: "이들의 부정한 행위를 납세자 본인인 원고 법인의 부정한 행위로 봄이 타당하다" -/
  a1 : w.fraudAct
  /-- [s23] 원문: "사기 등 범행으로 원고 법인의 각 사업연도 소득이 누락된 채 법인세 신고ㆍ납부가 이루어졌다" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d h
  refine .fraud hf.f3 (Or.inl hf.f2) ?_ h ?_ (Or.inl ⟨ha.a1, ha.a2, ?_⟩)
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · intro hv
    rw [hf.f1] at hv
    cases hv

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20131101
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두38959-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s86] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 2007 사업연도 법인세. 처분일(2013. 11. 1.)이 기산일부터 10년 안이라는 점을 보이려면 기산일이 필요한데, 판결문에는 2007 사업연도 법인세의 신고기한(또는 사업연도 종료일·기산일)을 날짜로 적은 구절이 없다. 역년 사업연도를 가정해 계산한 날짜는 전제로 쓸 수 없다. 1995. 1. 1. 이후 기산분이면 기간이 10년이라는 점만 부분 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 원심·제1심에도 신고기한, 사업연도 종료일, 기산일 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "법인세의 과세표준과 세액을 경정하면서" -/
  f1 : w.tax = .corporate
  /-- [s24] 원문: "10년의 장기 부과제척기간(2005 사업연도 내지 2007 사업연도)을 적용한 법인세 본세" -/
  f2 : w.levy = .principal
  /-- [s24] 원문: "원고에게 2005 사업연도부터 2010 사업연도까지의 법인세(가산세 포함)를 증액경정ㆍ고지하였다" -/
  f3 : w.liable = .taxpayer
  /-- [s24] 원문: "피고는 2013. 11. 1. 이 사건 지급금액에 관하여" -/
  f4 : w.assessed = 20131101
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s85] 원문: "이들의 부정한 행위를 납세자 본인인 원고 법인의 부정한 행위로 봄이 타당하다" -/
  a1 : w.fraudAct
  /-- [s23] 원문: "사기 등 범행으로 원고 법인의 각 사업연도 소득이 누락된 채 법인세 신고ㆍ납부가 이루어졌다" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d h
  refine .fraud hf.f3 (Or.inl hf.f2) ?_ h ?_ (Or.inl ⟨ha.a1, ha.a2, ?_⟩)
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · intro hv
    rw [hf.f1] at hv
    cases hv

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20131101
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2017Du38959
