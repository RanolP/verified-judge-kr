import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-09-10 선고 2010두1385 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2010두1385.md` (sha256 `6d88ab56a84a208b…`).
문장 대장: `docs/nts26/ledger/2010두1385.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2010Du1385

namespace I1

/-!
## 쟁점 2010두1385-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s34] 원문: "원심이 증권거래세의 부과제척기간을 10년으로 본 결론은 정당하고"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 증권거래세의 과세표준신고기한(filingDue)을 날짜로 적은 문장도, 법원이 기산일을 밝힌 문장도 없다(양도일 1999. 12. 17., 신고일 2000. 2. 29., 처분일 2006. 5. 4.만 있다). 그래서 StartsOn w d와 처분일이 기산일부터 10년 안이라는 점을 끌어낼 수 없다. 1995. 1. 1. 이후 기산분이면 기간이 10년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1999년 12월 귀속 증권거래세 17,875,000원(가산세 포함)을 각 증액하는 이 사건 처분" -/
  f1 : w.tax = .securities
  /-- [s15] 원문: "1999년 12월 귀속 증권거래세 17,875,000원(가산세 포함)" -/
  f2 : w.levy = .principal
  /-- [s27] 원문: "이 사건 주식의 양도자인 원고가" -/
  f3 : w.liable = .taxpayer
  /-- [s15] 원문: "2006. 5. 4. 원고에게" -/
  f4 : w.assessed = 20060504
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "소외 1의 사기 기타 부정한 행위에 의하여" -/
  a1 : w.fraudAct
  /-- [s33] 원문: "원고의 증권거래세가 포탈되었으므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d h
  have _ := hf.f4
  have _ := hf.f6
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
    tax := .securities
    assessed := 20060504
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2010Du1385
