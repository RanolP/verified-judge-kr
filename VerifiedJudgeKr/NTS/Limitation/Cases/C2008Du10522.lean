import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2010-12-23 선고 2008두10522 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-12-23_2008두10522.md` (sha256 `8c5e7b099aafbe71…`).
문장 대장: `docs/nts26/ledger/2008두10522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2008Du10522

namespace I1

/-!
## 쟁점 2008두10522-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "부과제척기간을 도과하여 한 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1996년 귀속 종합소득세 29,228,790원" -/
  f1 : w.tax = .income
  /-- [s19] 원문: "1996년 귀속 종합소득세 29,228,790원" -/
  f2 : w.levy = .principal
  /-- [s19] 원문: "원고의 1996년 및 1997년 귀속 각 종합소득세에서 에스텍에 대하여 이루어진 위 원천징수분 소득세 징수처분 부분을 제외한 나머지" -/
  f3 : w.liable = .taxpayer
  /-- [s19] 원문: "피고는 2004. 2. 1." -/
  f4 : w.assessed = 20040201
  /-- [s19] 원문: "원고는 1996년 종합소득세 과세표준 및 1997년 종합소득세 과세표준을 각 그 법정신고기한 내에 신고한 사실" -/
  f5 : w.filedInTime = true
  /-- [s19] 원문: "인정상여처분을 한 다음 2003. 7. 3. 소득금액변동통지를 한 사실" -/
  f6 : ∃ t, w.disposedOn = some t ∧ t ≤ 20030703
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "부과제척기간 기산일인 1997. 6. 1. 및 1998. 6. 1.부터" -/
  a1 : StartsOn w 19970601
  /-- [s21] 원문: "‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수 없으므로" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  obtain ⟨t, ht, hle⟩ := hf.f6
  refine ⟨19970601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ (not_nonFiling_of_filed w hf.f5) (Or.inl ?_)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f7]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · rw [hf.f4]
      decide
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20040201
    filingDue := 19970531
    disposedOn := some 20030701 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨20030701, rfl, by decide⟩, rfl⟩, ⟨?_, ?_⟩⟩
  · exact startsOn_filing model 19970531 19970601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)
  · exact fun h => h.1

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두10522-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "부과제척기간을 도과하여 한 처분으로서 무효이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1997년 귀속 종합소득세 39,372,290원" -/
  f1 : w.tax = .income
  /-- [s19] 원문: "1997년 귀속 종합소득세 39,372,290원" -/
  f2 : w.levy = .principal
  /-- [s19] 원문: "원고의 1996년 및 1997년 귀속 각 종합소득세에서 에스텍에 대하여 이루어진 위 원천징수분 소득세 징수처분 부분을 제외한 나머지" -/
  f3 : w.liable = .taxpayer
  /-- [s19] 원문: "피고는 2004. 2. 1." -/
  f4 : w.assessed = 20040201
  /-- [s19] 원문: "원고는 1996년 종합소득세 과세표준 및 1997년 종합소득세 과세표준을 각 그 법정신고기한 내에 신고한 사실" -/
  f5 : w.filedInTime = true
  /-- [s19] 원문: "인정상여처분을 한 다음 2003. 7. 3. 소득금액변동통지를 한 사실" -/
  f6 : ∃ t, w.disposedOn = some t ∧ t ≤ 20030703
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "부과제척기간 기산일인 1997. 6. 1. 및 1998. 6. 1.부터" -/
  a1 : StartsOn w 19980601
  /-- [s21] 원문: "‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수 없으므로" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  obtain ⟨t, ht, hle⟩ := hf.f6
  refine ⟨19980601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ (not_nonFiling_of_filed w hf.f5) (Or.inl ?_)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f7]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · rw [hf.f4]
      decide
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20040201
    filingDue := 19980531
    disposedOn := some 20030701 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨20030701, rfl, by decide⟩, rfl⟩, ⟨?_, ?_⟩⟩
  · exact startsOn_filing model 19980531 19980601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)
  · exact fun h => h.1

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2008Du10522
