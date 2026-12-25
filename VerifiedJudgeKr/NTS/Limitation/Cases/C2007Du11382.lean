import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2010-04-29 선고 2007두11382 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2007두11382.md` (sha256 `e1d833e3420f7d8d…`).
문장 대장: `docs/nts26/ledger/2007두11382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du11382

namespace I1

/-!
## 쟁점 2007두11382-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s20] 원문: "늦어도 2003. 6. 1. 그 부과제척기간이 모두 도과되었다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소외 3의 1995, 1996, 1997년 귀속분 소득세에 대한 부과제척기간" -/
  f1 : w.tax = .income
  /-- [s18] 원문: "원고의 대표자인 소외 3에 대한 인정상여처분을 하고" -/
  f2 : w.liable = .taxpayer
  /-- [s20] 원문: "소외 3의 1995, 1996, 1997년 귀속분 소득세에 대한 부과제척기간" -/
  f3 : w.levy = .principal
  /-- [s18] 원문: "2003. 8. 11. 그에 따른 소득금액변동통지(이하 ‘이 사건 소득금액변동통지’라고 한다)를 한 사실" -/
  f4 : w.assessed = 20030811
  /-- [s18] 원문: "소외 3에 대한 인정상여처분을 하고 2003. 8. 11. 그에 따른 소득금액변동통지" -/
  f5 : ∃ t, w.disposedOn = some t ∧ t ≤ 20030811

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "그 인정상여처분으로 인한 소득세에 관한 한 구 국세기본법 제26조의2 제1항 제1호 소정의 ‘납세자가 사기 기타 부정한 행위로써 국세를 포탈한 경우’에 해당한다고 볼 수는 없고" -/
  a1 : ¬ FraudEvasion w
  /-- [s20] 원문: "제26조의2 제1항 제3호에 의하여 5년이 된다고 보아야 하므로, 늦어도 2003. 6. 1. 그 부과제척기간이 모두 도과되었다고 할 것이다" -/
  a2 : ∃ d, StartsOn w d ∧ 19950101 ≤ d ∧ d + 50000 ≤ 20030601
  /-- [s20] 원문: "원칙으로 돌아가 구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제26조의2 제1항 제3호에 의하여 5년이 된다고 보아야 하므로" -/
  a3 : ¬ NonFiling w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  obtain ⟨d, hs, h95, hd⟩ := ha.a2
  obtain ⟨t, ht, htl⟩ := hf.f5
  refine ⟨d, 5, hs, ?_, ?_⟩
  · refine .base hf.f2 (Or.inl hf.f3) ?_ h95 ?_ ?_ ha.a3 (Or.inl ?_)
    · simp [IG, hf.f1]
    · unfold Plain
      split
      · trivial
      · exact Nat.lt_of_le_of_lt (Nat.le_add_right d 50000) (Nat.lt_of_le_of_lt hd (by decide))
      · exact Nat.lt_of_le_of_lt (Nat.le_add_right d 50000) (Nat.lt_of_le_of_lt hd (by decide))
    · exact fun h => h.elim ha.a1 (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt htl (by decide)))
    · rw [hf.f4]
      decide
  · rw [hf.f4]
    exact Nat.le_trans hd (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 19980531
    assessed := 20030811
    disposedOn := some 20030811 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨20030811, rfl, by decide⟩⟩, ⟨fun h => h.1, ⟨19980601, ?_, by decide, by decide⟩, not_nonFiling_of_filed model rfl⟩⟩
  exact startsOn_filing model 19980531 19980601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2007Du11382
