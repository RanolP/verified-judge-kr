import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2018-03-29 선고 2017두69991 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2017두69991.md` (sha256 `f0226d4d125f8a84…`).
문장 대장: `docs/nts26/ledger/2017두69991.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2017Du69991

namespace I1

/-!
## 쟁점 2017두69991-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 판결문은 신고기한이나 기산일의 날짜를 적지 않고 '당해 국세를 부과할 수 있는 날부터 5년의 기간이 경과한 후에야 이루어진 것이 역수상 명백'하다고만 한다(s23). 이 구절은 결론의 기간 비교 그 자체여서 판단 전제로 받지 않았다. 귀속연도에서 신고기한을 계산하는 규칙·어휘도 없다. 또 2004년·2005년 귀속 종합소득세를 원고가 기한 안에 신고했는지 말하는 구절이 없어 무신고(7년)가 아니라는 점도 끌어낼 수 없다(법원은 제3호 5년이라고만 했다). 부정행위가 아니라는 판단에서 Long이 아니라는 점, 그리고 기산일이 1995. 1. 1. 이후이고 무신고가 아니라면 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f1 : w.tax = .income
  /-- [s15] 원문: "2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f2 : w.levy = .principal
  /-- [s15] 원문: "피고는, 위와 같이 명의신탁된 주식에 대하여 지급된 2004년 및 2005년 각 배당금이 실질적으로 원고에게 귀속되었다는 이유로, 2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f3 : w.liable = .taxpayer
  /-- [s15] 원문: "2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f4 : w.assessed = 20150309
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w ∧ ∀ d, 19950101 ≤ d → ¬ NonFiling w → Period w d 5 := by
  have hl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a1) (not_disposedLong_of_none w hf.f6)
  refine ⟨hl, ?_⟩
  intro d hd hn
  exact .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) hd (by simp [Plain, hf.f5]) hl hn (Or.inr hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150309 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두69991-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 판결문은 신고기한이나 기산일의 날짜를 적지 않고 '당해 국세를 부과할 수 있는 날부터 5년의 기간이 경과한 후에야 이루어진 것이 역수상 명백'하다고만 한다(s23). 이 구절은 결론의 기간 비교 그 자체여서 판단 전제로 받지 않았다. 귀속연도에서 신고기한을 계산하는 규칙·어휘도 없다. 또 2004년·2005년 귀속 종합소득세를 원고가 기한 안에 신고했는지 말하는 구절이 없어 무신고(7년)가 아니라는 점도 끌어낼 수 없다(법원은 제3호 5년이라고만 했다). 부정행위가 아니라는 판단에서 Long이 아니라는 점, 그리고 기산일이 1995. 1. 1. 이후이고 무신고가 아니라면 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2005년 귀속 종합소득세 부과처분을 하였다" -/
  f1 : w.tax = .income
  /-- [s15] 원문: "2005년 귀속 종합소득세 부과처분을 하였다" -/
  f2 : w.levy = .principal
  /-- [s15] 원문: "피고는, 위와 같이 명의신탁된 주식에 대하여 지급된 2004년 및 2005년 각 배당금이 실질적으로 원고에게 귀속되었다는 이유로, 2015. 3. 9. 2004년 귀속 종합소득세 부과처분을, 같은 달 11일 2005년 귀속 종합소득세 부과처분을 하였다" -/
  f3 : w.liable = .taxpayer
  /-- [s15] 원문: "2015. 3. 9. 2004년 귀속 종합소득세 부과처분을, 같은 달 11일 2005년 귀속 종합소득세 부과처분을 하였다" -/
  f4 : w.assessed = 20150311
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w ∧ ∀ d, 19950101 ≤ d → ¬ NonFiling w → Period w d 5 := by
  have hl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a1) (not_disposedLong_of_none w hf.f6)
  refine ⟨hl, ?_⟩
  intro d hd hn
  exact .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) hd (by simp [Plain, hf.f5]) hl hn (Or.inr hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150311 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017두69991-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 판결문은 신고기한이나 기산일의 날짜를 적지 않고 '당해 국세를 부과할 수 있는 날부터 5년의 기간이 경과한 후에야 이루어진 것이 역수상 명백'하다고만 한다(s23). 이 구절은 결론의 기간 비교 그 자체여서 판단 전제로 받지 않았다. 귀속연도에서 신고기한을 계산하는 규칙·어휘도 없다. 양도소득세를 2008. 8. 29.경 신고했다는 사실(s14, s21)은 있으나 법정신고기한을 말하는 구절이 없어 기한 안의 신고(filedInTime)로 옮기지 못했다. 부정행위가 아니라는 판단에서 Long이 아니라는 점, 그리고 기산일이 1995. 1. 1. 이후이고 무신고가 아니라면 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f1 : w.tax = .income
  /-- [s16] 원문: "원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f2 : w.levy = .principal
  /-- [s16] 원문: "2015. 3. 17. 원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f3 : w.liable = .taxpayer
  /-- [s16] 원문: "2015. 3. 17. 원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f4 : w.assessed = 20150317
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct
  /-- [s22] 원문: "이러한 사소한 세액의 차이만을 내세워 조세포탈의 목적에 따른 부정한 적극적 행위가 있다고 볼 수 없다" -/
  a2 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Long w ∧ ∀ d, 19950101 ≤ d → ¬ NonFiling w → Period w d 5 := by
  have hl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a1) (not_disposedLong_of_none w hf.f6)
  refine ⟨hl, ?_⟩
  intro d hd hn
  exact .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) hd (by simp [Plain, hf.f5]) hl hn (Or.inr hf.f6)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150317 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2017Du69991
