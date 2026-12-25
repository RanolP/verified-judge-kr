import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2009-05-28 선고 2007두24364 (종합소득세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2009-05-28_2007두24364.md` (sha256 `093936d60cd9480d…`).
문장 대장: `docs/nts26/ledger/2007두24364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du24364

namespace I1

/-!
## 쟁점 2007두24364-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s26] 원문: "이 사건 각 부과처분은 그 제척기간이 경과한 후의 것으로서 무효라고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "1996년 귀속 종합소득세 51,687,200원" -/
  f1 : w.tax = .income
  /-- [s26] 원문: "1996년 귀속 종합소득세 51,687,200원" -/
  f2 : w.levy = .principal
  /-- [s26] 원문: "원고의 1996년 및 1997년 귀속 각 종합소득세에 대한 부과제척기간" -/
  f3 : w.liable = .taxpayer
  /-- [s26] 원문: "원고는 1996년 및 1997년 귀속 부동산임대소득과 근로소득에 대한 각 종합소득과세표준신고서를 그 법정기한 내에 제출하였는데" -/
  f4 : w.filedInTime = true
  /-- [s26] 원문: "2003. 6. 이후 이루어진 이 사건 각 부과처분" -/
  f5 : 20030601 ≤ w.assessed
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "그 기산일은 1996년 및 1997년 귀속 각 종합소득세의 과세표준신고기한 다음날인 1997. 6. 1.과 1998. 6. 1.이므로" -/
  a1 : StartsOn w 19970601
  /-- [s26] 원문: "부정한 행위로써 이자소득에 대한 종합소득세를 포탈한 것으로는 보기 어려운 사정" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  refine ⟨19970601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ (not_nonFiling_of_filed w hf.f4) (Or.inr hf.f7)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f6]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_none w hf.f7)
  · exact Nat.le_trans (by decide) hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20031108
    filingDue := 19970531 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by decide, rfl, rfl⟩, ⟨?_, ?_⟩⟩
  · exact startsOn_filing model 19970531 19970601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)
  · exact fun h => h.1

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두24364-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s26] 원문: "이 사건 각 부과처분은 그 제척기간이 경과한 후의 것으로서 무효라고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "1997년 귀속 종합소득세 438,659,120원" -/
  f1 : w.tax = .income
  /-- [s26] 원문: "1997년 귀속 종합소득세 438,659,120원" -/
  f2 : w.levy = .principal
  /-- [s26] 원문: "원고의 1996년 및 1997년 귀속 각 종합소득세에 대한 부과제척기간" -/
  f3 : w.liable = .taxpayer
  /-- [s26] 원문: "원고는 1996년 및 1997년 귀속 부동산임대소득과 근로소득에 대한 각 종합소득과세표준신고서를 그 법정기한 내에 제출하였는데" -/
  f4 : w.filedInTime = true
  /-- [s26] 원문: "2003. 6. 이후 이루어진 이 사건 각 부과처분" -/
  f5 : 20030601 ≤ w.assessed
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "그 기산일은 1996년 및 1997년 귀속 각 종합소득세의 과세표준신고기한 다음날인 1997. 6. 1.과 1998. 6. 1.이므로" -/
  a1 : StartsOn w 19980601
  /-- [s26] 원문: "부정한 행위로써 이자소득에 대한 종합소득세를 포탈한 것으로는 보기 어려운 사정" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  refine ⟨19980601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ (not_nonFiling_of_filed w hf.f4) (Or.inr hf.f7)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f6]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_none w hf.f7)
  · exact Nat.le_trans (by decide) hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20031108
    filingDue := 19980531 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by decide, rfl, rfl⟩, ⟨?_, ?_⟩⟩
  · exact startsOn_filing model 19980531 19980601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)
  · exact fun h => h.1

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2007Du24364
