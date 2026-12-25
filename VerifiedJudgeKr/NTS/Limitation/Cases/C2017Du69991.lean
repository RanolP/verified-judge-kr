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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct
  /-- [원심 서울고등법원 2017-10-18 선고 2017누38555 · a27] 원문: "2004년 귀속 종합소득세의 경우 2005. 6. 1."
  상급심에서 파기·배척되지 않음: 원심이 인용·설시한 기산일이다. 대법원이 파기한 것은 부정행위 판단(s24·s25)이고 기산일은 다투지 않았다. -/
  a2 : StartsOn w 20050601

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨20050601, 7, ha.a2, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide)
      (by simp [Plain, hf.f5]) hnl h, by rw [hf.f4]; decide⟩
  | inr h => exact ⟨20050601, 5, ha.a2, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide)
      (by simp [Plain, hf.f5]) hnl h (Or.inl (by rw [hf.f4]; decide)), by rw [hf.f4]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150309
    filingDue := 20050531 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨fun h => h, startsOn_filing model 20050531 20050601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두69991-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct
  /-- [원심 서울고등법원 2017-10-18 선고 2017누38555 · a27] 원문: "2005년 귀속 종합소득세의 경우 2006. 6. 1."
  상급심에서 파기·배척되지 않음: 원심이 인용·설시한 기산일이다. 대법원이 파기한 것은 부정행위 판단(s24·s25)이고 기산일은 다투지 않았다. -/
  a2 : StartsOn w 20060601

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨20060601, 7, ha.a2, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide)
      (by simp [Plain, hf.f5]) hnl h, by rw [hf.f4]; decide⟩
  | inr h => exact ⟨20060601, 5, ha.a2, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide)
      (by simp [Plain, hf.f5]) hnl h (Or.inl (by rw [hf.f4]; decide)), by rw [hf.f4]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150311
    filingDue := 20060531 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨fun h => h, startsOn_filing model 20060531 20060601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017두69991-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "위 각 처분은 부과제척기간이 이미 경과한 후에 이루어진 것으로서 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고의 주식 명의신탁 행위와 이에 뒤따르는 부수행위를 조세포탈의 목적에서 비롯된 부정한 적극적인 행위로 볼 수 없다" -/
  a1 : ¬ w.fraudAct
  /-- [s22] 원문: "이러한 사소한 세액의 차이만을 내세워 조세포탈의 목적에 따른 부정한 적극적 행위가 있다고 볼 수 없다" -/
  a2 : ¬ w.fraudAct
  /-- [원심 서울고등법원 2017-10-18 선고 2017누38555 · a27] 원문: "2008년 귀속 양도소득세의 경우 2009. 6. 1."
  상급심에서 파기·배척되지 않음: 원심이 인용·설시한 기산일이다. 대법원이 파기한 것은 부정행위 판단(s24·s25)이고 기산일은 다투지 않았다. -/
  a3 : StartsOn w 20090601

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  have hnl : ¬ Long w := fun h => h.elim (fun f => ha.a1 f.1) (not_disposedLong_of_none w hf.f6)
  exact ⟨20090601, 5, ha.a3, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide) (by simp [Plain, hf.f5]) hnl
    (not_nonFiling_of_filed w hf.f7) (Or.inl (by rw [hf.f4]; decide)), by rw [hf.f4]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20150317
    filingDue := 20090531
    filedInTime := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨fun h => h, fun h => h, startsOn_filing model 20090531 20090601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2017Du69991
