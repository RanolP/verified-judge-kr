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

이 판결이 스스로 세운 법리로 증명함: void_after_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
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
  /-- [s19] 원문: "1996년 귀속 종합소득세 29,228,790원" -/
  f8 : w.incomeYear = some 1996
  /-- [s19] 원문: "원고는 1996년 종합소득세 과세표준 및 1997년 종합소득세 과세표준을 각 그 법정신고기한 내에 신고한 사실" -/
  f9 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수 없으므로" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨t, ht, hle⟩ := hf.f6
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 1996 19970601 19970615 hf.f9 (by decide)
  refine ⟨⟨_, 5, .incomeYear 1996 hf.f3 (Or.inl hf.f2) hf.f1 hf.f10 hf.f11 hf.f8 (by decide), ?_, ?_⟩, not_rulingSpecial_of_none w hf.f12⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (Nat.le_trans (by decide) hlo) ?_ ?_ (not_nonFiling_of_filed w hf.f5) (Or.inl ?_)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f7]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · rw [hf.f4]
      decide
  · rw [hf.f4]
    exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20040201
    incomeYear := some 1996
    disposedOn := some 20030701 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨20030701, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두10522-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s23] 원문: "부과제척기간을 도과하여 한 처분으로서 무효이다"

이 판결이 스스로 세운 법리로 증명함: void_after_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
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
  /-- [s19] 원문: "1997년 귀속 종합소득세 39,372,290원" -/
  f8 : w.incomeYear = some 1997
  /-- [s19] 원문: "원고는 1996년 종합소득세 과세표준 및 1997년 종합소득세 과세표준을 각 그 법정신고기한 내에 신고한 사실" -/
  f9 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수 없으므로" -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨t, ht, hle⟩ := hf.f6
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 1997 19980601 19980615 hf.f9 (by decide)
  refine ⟨⟨_, 5, .incomeYear 1997 hf.f3 (Or.inl hf.f2) hf.f1 hf.f10 hf.f11 hf.f8 (by decide), ?_, ?_⟩, not_rulingSpecial_of_none w hf.f12⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (Nat.le_trans (by decide) hlo) ?_ ?_ (not_nonFiling_of_filed w hf.f5) (Or.inl ?_)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f7]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · rw [hf.f4]
      decide
  · rw [hf.f4]
    exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20040201
    incomeYear := some 1997
    disposedOn := some 20030701 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨20030701, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2008Du10522
