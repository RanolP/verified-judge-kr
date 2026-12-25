import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2014-04-10 선고 2013두22109 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-10_2013두22109.md` (sha256 `3c7d7c82979fb02b…`).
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

**미증명** (no_facts): 판결문에는 부정행위로 포탈했는지를 말하는 구절이 없다. 5년 기간이 적용된다는 s14의 결론에서 ¬ FraudEvasion w를 거꾸로 뽑지 않는다. 부정행위 포탈이 없으면 만료라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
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
  /-- [s7] 원문: "소외인이 2004년 귀속 종합소득세 과세표준신고서를 2005. 5. 31.까지 제출하지 아니한" -/
  f7 : w.filedInTime = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.optionOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "소외인에게 2004년 귀속 종합소득세를 부과할 수 있는 날인 2005. 6. 1.부터" -/
  a1 : StartsOn w 20050601

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FraudEvasion w → Expired w := by
  intro hnf
  obtain ⟨t, ht, hle⟩ := hf.f5
  refine ⟨20050601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ ?_ ?_
    · simp [IG, hf.f1]
    · simp [Plain, hf.f8]
    · exact fun h => h.elim hnf (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
    · exact not_nonFiling_of_excused w ⟨hf.f1, fun _ => hf.f9, Or.inr ⟨⟨t, ht⟩, hf.f6⟩⟩
    · exact Or.inl (by rw [hf.f4]; decide)
  · rw [hf.f4]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20110613
    filingDue := 20050531
    disposedOn := some 20110613
    noOtherIncome := true
    filedInTime := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨20110613, rfl, by decide⟩, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  · exact startsOn_filing model 20050531 20050601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du22109
