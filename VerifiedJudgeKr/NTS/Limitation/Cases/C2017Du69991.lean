import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2018-03-29 선고 2017두69991 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2017두69991.md` (sha256 `f0226d4d125f8a84…`).
원심: 서울고등법원 2017-10-18 선고 2017누38555, precedent-kr `세무/하급심/서울고등법원_2017-10-18_2017누38555.md` (sha256 `ca096c2430dbfab2…`).
제1심: 인천지방법원 2017-02-03 선고 2015구합51174, precedent-kr `세무/하급심/인천지방법원_2017-02-03_2015구합51174.md` (sha256 `a7d3a178334f837b…`).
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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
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
  /-- [s15] 원문: "2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f7 : w.incomeYear = some 2004
  /-- [s15] 원문: "각 배당금이 실질적으로 원고에게 귀속되었다는 이유로, 2015. 3. 9. 2004년 귀속 종합소득세 부과처분을" -/
  f8 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2004 20050601 20050615 hf.f8 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2004)) := .incomeYear 2004 hf.f3 (Or.inl hf.f2) hf.f1 hf.f9 hf.f10 hf.f7 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2004) := Nat.le_trans (by decide) hlo
  refine ⟨?_, not_rulingSpecial_of_none w hf.f11⟩
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨_, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h,
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩
  | inr h => exact ⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h
      (Or.inl (by rw [hf.f4]; decide)), by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150309
    incomeYear := some 2004 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두69991-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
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
  /-- [s15] 원문: "2005년 귀속 종합소득세 부과처분을 하였다" -/
  f7 : w.incomeYear = some 2005
  /-- [s15] 원문: "각 배당금이 실질적으로 원고에게 귀속되었다는 이유로, 2015. 3. 9. 2004년 귀속 종합소득세 부과처분을, 같은 달 11일 2005년 귀속 종합소득세 부과처분을 하였다" -/
  f8 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2005 20060601 20060615 hf.f8 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2005)) := .incomeYear 2005 hf.f3 (Or.inl hf.f2) hf.f1 hf.f9 hf.f10 hf.f7 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2005) := Nat.le_trans (by decide) hlo
  refine ⟨?_, not_rulingSpecial_of_none w hf.f11⟩
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨_, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h,
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩
  | inr h => exact ⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h
      (Or.inl (by rw [hf.f4]; decide)), by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150311
    incomeYear := some 2005 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017두69991-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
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
  /-- [s14] 원문: "같은 해 8. 29.경 자신을 포함한 각 주식 명의자들의 명의로 양도소득세를 신고하였다" -/
  f7 : w.filedInTime = true
  /-- [s16] 원문: "원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f8 : w.incomeYear = some 2008
  /-- [s16] 원문: "원고에게 2008년 귀속 양도소득세 부과처분을 하였다" -/
  f9 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2008 20090601 20090615 hf.f9 (by decide)
  refine ⟨⟨_, 5, .incomeYear 2008 hf.f3 (Or.inl hf.f2) hf.f1 hf.f10 hf.f11 hf.f8 (by decide), .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) (by simp [Plain, hf.f5]) hnl
    (not_nonFiling_of_filed w hf.f7) (Or.inl (by rw [hf.f4]; decide)), ?_⟩, not_rulingSpecial_of_none w hf.f12⟩
  rw [hf.f4]
  exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150317
    filedInTime := true
    incomeYear := some 2008 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2017Du69991
