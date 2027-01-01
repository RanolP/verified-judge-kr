import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2018-12-13 선고 2018두128 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2018두128.md` (sha256 `5d1b8fc54025ab5f…`).
문장 대장: `docs/nts26/ledger/2018두128.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2018Du128

namespace I1

/-!
## 쟁점 2018두128-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s54] 원문: "부과제척기간이 지나 이루어진 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f3 : w.liable = .taxpayer
  /-- [s54] 원문: "2010. 6. 28.에야 비로소 이루어졌으므로" -/
  f4 : w.assessed = 20100628
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f6 : w.incomeYear = some 2001
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f7 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고가 홍콩법인의 돈을 Golden Quarter, Virtual Capital 명의 계좌에 수수료 등 명목으로 송금한 행위와 그 과정에서 이루어진 행위들은 구 국세기본법 제26조의2 제1항 제1호에서 정한 ‘사기 기타 부정한 행위’에 해당한다고 보기 어렵다" -/
  a2 : ¬ w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2001 20020601 20020615 hf.f7 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2001)) := .incomeYear 2001 hf.f3 (Or.inl hf.f2) hf.f1 hf.f8 hf.f9 hf.f6 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2001) := Nat.le_trans (by decide) hlo
  have hp : Plain w (nextDay (incomeDueOn w 2001)) 20190101 := by
    unfold Plain
    split
    · trivial
    · exact Nat.lt_of_le_of_lt hhi (by decide)
    · exact Nat.lt_of_le_of_lt hhi (by decide)
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a2) (not_disposedLong_of_none w hf.f5)
  refine ⟨?_, not_rulingSpecial_of_none w hf.f10⟩
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨_, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl h,
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩
  | inr h => exact ⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl h (Or.inr hf.f5),
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2001 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두128-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s54] 원문: "부과제척기간이 지나 이루어진 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f3 : w.liable = .taxpayer
  /-- [s54] 원문: "2010. 6. 28.에야 비로소 이루어졌으므로" -/
  f4 : w.assessed = 20100628
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f6 : w.incomeYear = some 2002
  /-- [s54] 원문: "원고의 2001년·2002년 귀속 종합소득세" -/
  f7 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고가 홍콩법인의 돈을 Golden Quarter, Virtual Capital 명의 계좌에 수수료 등 명목으로 송금한 행위와 그 과정에서 이루어진 행위들은 구 국세기본법 제26조의2 제1항 제1호에서 정한 ‘사기 기타 부정한 행위’에 해당한다고 보기 어렵다" -/
  a2 : ¬ w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2002 20030601 20030615 hf.f7 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2002)) := .incomeYear 2002 hf.f3 (Or.inl hf.f2) hf.f1 hf.f8 hf.f9 hf.f6 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2002) := Nat.le_trans (by decide) hlo
  have hp : Plain w (nextDay (incomeDueOn w 2002)) 20190101 := by
    unfold Plain
    split
    · trivial
    · exact Nat.lt_of_le_of_lt hhi (by decide)
    · exact Nat.lt_of_le_of_lt hhi (by decide)
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a2) (not_disposedLong_of_none w hf.f5)
  refine ⟨?_, not_rulingSpecial_of_none w hf.f10⟩
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨_, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl h,
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩
  | inr h => exact ⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl h (Or.inr hf.f5),
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2002 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018두128-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s86] 원문: "부과제척기간이 지나 이루어진 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f3 : w.liable = .taxpayer
  /-- [s86] 원문: "2010. 6. 28.에야 비로소 이루어졌으므로" -/
  f4 : w.assessed = 20100628
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f6 : w.incomeYear = some 2003
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f7 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s80] 원문: "2002년경부터 2003년경까지 소외 1·소외 2 명의로 받은 Gundo International 배당금과 2003년경부터 2004년경까지 소외 1·소외 3 명의로 받은 MOA 배당금에 관한 원고의 소득세 납부의무와 관련해서 구 국세기본법 제26조의2 제1항 제1호에서 정한 ‘사기 기타 부정한 행위’가 있었다고 보기 어렵다" -/
  a2 : ¬ w.fraudAct
  /-- [s85] 원문: "부과제척기간은 구 국세기본법 제26조의2 제1항 제3호에 따라 5년으로 봄이 타당하다" -/
  a4 : ¬ NonFiling w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2003 20040601 20040615 hf.f7 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2003)) := .incomeYear 2003 hf.f3 (Or.inl hf.f2) hf.f1 hf.f8 hf.f9 hf.f6 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2003) := Nat.le_trans (by decide) hlo
  have hp : Plain w (nextDay (incomeDueOn w 2003)) 20190101 := by
    unfold Plain
    split
    · trivial
    · exact Nat.lt_of_le_of_lt hhi (by decide)
    · exact Nat.lt_of_le_of_lt hhi (by decide)
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a2) (not_disposedLong_of_none w hf.f5)
  refine ⟨⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl ha.a4 (Or.inr hf.f5), ?_⟩, not_rulingSpecial_of_none w hf.f10⟩
  rw [hf.f4]
  exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2003 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h, not_nonFiling_of_filed model rfl⟩⟩

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2018두128-4 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s86] 원문: "부과제척기간이 지나 이루어진 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f3 : w.liable = .taxpayer
  /-- [s86] 원문: "2010. 6. 28.에야 비로소 이루어졌으므로" -/
  f4 : w.assessed = 20100628
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f6 : w.incomeYear = some 2004
  /-- [s86] 원문: "원고의 2002년·2003년·2004년 귀속 종합소득세" -/
  f7 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s80] 원문: "2002년경부터 2003년경까지 소외 1·소외 2 명의로 받은 Gundo International 배당금과 2003년경부터 2004년경까지 소외 1·소외 3 명의로 받은 MOA 배당금에 관한 원고의 소득세 납부의무와 관련해서 구 국세기본법 제26조의2 제1항 제1호에서 정한 ‘사기 기타 부정한 행위’가 있었다고 보기 어렵다" -/
  a2 : ¬ w.fraudAct
  /-- [s85] 원문: "부과제척기간은 구 국세기본법 제26조의2 제1항 제3호에 따라 5년으로 봄이 타당하다" -/
  a4 : ¬ NonFiling w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2004 20050601 20050615 hf.f7 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2004)) := .incomeYear 2004 hf.f3 (Or.inl hf.f2) hf.f1 hf.f8 hf.f9 hf.f6 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2004) := Nat.le_trans (by decide) hlo
  have hp : Plain w (nextDay (incomeDueOn w 2004)) 20190101 := by
    unfold Plain
    split
    · trivial
    · exact Nat.lt_of_le_of_lt hhi (by decide)
    · exact Nat.lt_of_le_of_lt hhi (by decide)
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a2) (not_disposedLong_of_none w hf.f5)
  refine ⟨⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 hp hnl ha.a4 (Or.inr hf.f5), ?_⟩, not_rulingSpecial_of_none w hf.f10⟩
  rw [hf.f4]
  exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2004 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h, not_nonFiling_of_filed model rfl⟩⟩

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2018두128-5 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s207] 원문: "5년의 통상 부과제척기간을 적용하더라도 처분 당시 부과제척기간이 지나지 않았음이 역수상 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된 Golden Quarter, Virtual Capital, Crest, Premier Group 명의 계좌에 자금을 예치하고 위 계좌에서 발생한 이자를 받거나" -/
  f3 : w.liable = .taxpayer
  /-- [s207] 원문: "2005∼2007년 귀속 종합소득세 부과처분은 2010. 6. 28.에 이루어졌고" -/
  f4 : w.assessed = 20100628
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f5 : w.incomeYear = some 2005
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된" -/
  f6 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.permitValidYear = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2005 20060601 20060615 hf.f6 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2005)) := .incomeYear 2005 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f8 hf.f5 (by decide)
  refine within_of_five w _ hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) ?_ (Or.inl (by rw [hf.f4]; decide))
    (by rw [hf.f4]; exact Nat.lt_of_lt_of_le (by decide : 20100628 < 20060601 + 50000) (Nat.add_le_add_right hlo _))
  unfold Plain
  split
  · trivial
  · exact Nat.lt_of_le_of_lt hhi (by decide)
  · exact Nat.lt_of_le_of_lt hhi (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2005 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2018두128-6 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s207] 원문: "5년의 통상 부과제척기간을 적용하더라도 처분 당시 부과제척기간이 지나지 않았음이 역수상 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된 Golden Quarter, Virtual Capital, Crest, Premier Group 명의 계좌에 자금을 예치하고 위 계좌에서 발생한 이자를 받거나" -/
  f3 : w.liable = .taxpayer
  /-- [s207] 원문: "2005∼2007년 귀속 종합소득세 부과처분은 2010. 6. 28.에 이루어졌고" -/
  f4 : w.assessed = 20100628
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f5 : w.incomeYear = some 2006
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된" -/
  f6 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.permitValidYear = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2006 20070601 20070615 hf.f6 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2006)) := .incomeYear 2006 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f8 hf.f5 (by decide)
  refine within_of_five w _ hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) ?_ (Or.inl (by rw [hf.f4]; decide))
    (by rw [hf.f4]; exact Nat.lt_of_lt_of_le (by decide : 20100628 < 20070601 + 50000) (Nat.add_le_add_right hlo _))
  unfold Plain
  split
  · trivial
  · exact Nat.lt_of_le_of_lt hhi (by decide)
  · exact Nat.lt_of_le_of_lt hhi (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2006 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I6

namespace I7

/-!
## 쟁점 2018두128-7 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s207] 원문: "5년의 통상 부과제척기간을 적용하더라도 처분 당시 부과제척기간이 지나지 않았음이 역수상 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된 Golden Quarter, Virtual Capital, Crest, Premier Group 명의 계좌에 자금을 예치하고 위 계좌에서 발생한 이자를 받거나" -/
  f3 : w.liable = .taxpayer
  /-- [s207] 원문: "2005∼2007년 귀속 종합소득세 부과처분은 2010. 6. 28.에 이루어졌고" -/
  f4 : w.assessed = 20100628
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f5 : w.incomeYear = some 2007
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된" -/
  f6 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.permitValidYear = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2007 20080601 20080615 hf.f6 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2007)) := .incomeYear 2007 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f8 hf.f5 (by decide)
  refine within_of_five w _ hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) ?_ (Or.inl (by rw [hf.f4]; decide))
    (by rw [hf.f4]; exact Nat.lt_of_lt_of_le (by decide : 20100628 < 20080601 + 50000) (Nat.add_le_add_right hlo _))
  unfold Plain
  split
  · trivial
  · exact Nat.lt_of_le_of_lt hhi (by decide)
  · exact Nat.lt_of_le_of_lt hhi (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2007 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I7

namespace I8

/-!
## 쟁점 2018두128-8 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s207] 원문: "5년의 통상 부과제척기간을 적용하더라도 처분 당시 부과제척기간이 지나지 않았음이 역수상 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f1 : w.tax = .income
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세에 대한 부과제척기간" -/
  f2 : w.levy = .principal
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된 Golden Quarter, Virtual Capital, Crest, Premier Group 명의 계좌에 자금을 예치하고 위 계좌에서 발생한 이자를 받거나" -/
  f3 : w.liable = .taxpayer
  /-- [s207] 원문: "2008년 귀속 종합소득세 부과처분은 2009. 11. 1.에 이루어졌다가 2010. 6. 28.에 증액 경정되었으므로" -/
  f4 : w.assessed = 20091101 ∨ w.assessed = 20100628
  /-- [s207] 원문: "2005∼2008년 귀속 종합소득세" -/
  f5 : w.incomeYear = some 2008
  /-- [s147] 원문: "당시 우리나라 거주자인 원고가 HSBC 은행에 개설된" -/
  f6 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.permitValidYear = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  have ha' : w.assessed ≤ 20100628 := hf.f4.elim (fun h => by rw [h]; decide) (fun h => by rw [h]; decide)
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2008 20090601 20090615 hf.f6 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2008)) := .incomeYear 2008 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f8 hf.f5 (by decide)
  refine within_of_five w _ hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) ?_ (Or.inl (Nat.lt_of_le_of_lt ha' (by decide)))
    (Nat.lt_of_le_of_lt ha' (Nat.lt_of_lt_of_le (by decide : 20100628 < 20090601 + 50000) (Nat.add_le_add_right hlo _)))
  unfold Plain
  split
  · trivial
  · exact Nat.lt_of_le_of_lt hhi (by decide)
  · exact Nat.lt_of_le_of_lt hhi (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20100628
    incomeYear := some 2008 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, Or.inr rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I8

end VJK.NTS.Limitation.Cases.C2018Du128
