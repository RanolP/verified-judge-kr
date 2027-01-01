import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2014-04-10 선고 2013두22109 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-10_2013두22109.md` (sha256 `3c7d7c82979fb02b…`).
원심: 서울고등법원 2013-09-11 선고 2012누36998, precedent-kr `세무/하급심/서울고등법원_2013-09-11_2012누36998.md` (sha256 `937dd78d837201d7…`).
문장 대장: `docs/nts26/ledger/2013두22109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du22109

namespace I1

/-!
## 쟁점 2013두22109-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s14] 원문: "5년의 부과제척기간이 경과하여 종합소득세 납세의무가 소멸된 후에 이루어진 이 사건 소득금액변동통지는 위법하다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: disposed_income_only, extinct_no_withholding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (14개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외인에게 2004년 귀속 종합소득세를 부과할 수 있는 날" -/
  f1 : w.tax = .income
  /-- [s14] 원문: "소외인에게 2004년 귀속 종합소득세를 부과할 수 있는 날" -/
  f2 : w.levy = .principal
  /-- [s14] 원문: "소외인에게 2004년 귀속 종합소득세를 부과할 수 있는 날" -/
  f3 : w.liable = .taxpayer
  /-- [s7] 원문: "2011. 6. 13. 원고에게 이 사건 소득금액변동통지를 한 사실" -/
  f4 : w.assessed = 20110613
  /-- [s7] 원문: "소외인의 2004년 귀속 상여로 소득처분하고 2011. 6. 13. 원고에게 이 사건 소득금액변동통지를 한 사실" -/
  f5 : ∃ t, w.disposedOn = some t ∧ t ≤ 20110613
  /-- [s14] 원문: "소외인은 2004년도에 소득처분에 따른 소득인 이 사건 쟁점금액 이외에 다른 종합소득이 없었으므로" -/
  f6 : w.noOtherIncome = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.optionOn = none
  /-- [s14] 원문: "소외인에게 2004년 귀속 종합소득세를 부과할 수 있는 날" -/
  f10 : w.incomeYear = some 2004
  /-- [s7] 원문: "소외인이 2004년 귀속 종합소득세 과세표준신고서를 2005. 5. 31.까지 제출하지 아니한" -/
  f11 : w.filer = .self
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f13 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f14 : w.rulingFinal = none
  /-- [s7] 원문: "2011. 6. 13. 원고에게 이 사건 소득금액변동통지를 한 사실" -/
  f15 : w.noticeToCorp = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2013-09-11 선고 2012누36998 · a24] 원문: "소득처분으로 인한 소득세에 관한 한 구 국세기본법 제26조의2 제1항 제1호가 규정한 ‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수는 없다"
  상급심에서 파기·배척되지 않음: 원심이 피고의 10년 주장을 배척한 판단이다. 상고이유와 파기 사유는 무신고라서 7년인지였고(s7, s16) 이 판단은 다투어지지 않았다. 대법원도 5년이 적용된다고 했다(s14). -/
  a2 : ¬ FraudEvasion w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeUnlawful w := by
  obtain ⟨t, ht, hle⟩ := hf.f5
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2004 20050601 20050615 hf.f11 (by decide)
  refine ⟨hf.f15, ⟨_, 5, .incomeYear 2004 hf.f3 (Or.inl hf.f2) hf.f1 hf.f12 hf.f13 hf.f10 (by decide), ?_, ?_⟩, not_rulingSpecial_of_none w hf.f14⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (Nat.le_trans (by decide) hlo) ?_ ?_ ?_ ?_
    · simp [IG, hf.f1]
    · simp [Plain, hf.f8]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · exact not_nonFiling_of_excused w ⟨hf.f1, fun _ => Or.inl hf.f9, Or.inr ⟨⟨t, ht⟩, hf.f6⟩⟩
    · exact Or.inl (by rw [hf.f4]; decide)
  · rw [hf.f4]
    exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20110613
    incomeYear := some 2004
    disposedOn := some 20110613
    noOtherIncome := true
    filedInTime := false
    noticeToCorp := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, ⟨20110613, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du22109
