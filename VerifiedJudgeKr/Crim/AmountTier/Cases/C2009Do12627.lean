import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2010-02-11 선고 2009도12627 (특정경제범죄가중처벌등에관한법률위반(사기)·방문판매등에관한법률위반·특정경제범죄가중처벌등에관한법률위반(횡령)·유사수신행위의규제에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2010-02-11_2009도12627.md` (sha256 `b5d05f04113cddb4…`).
문장 대장: `docs/agg3/ledger/2009도12627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do12627

namespace I1

/-!
## 쟁점 2009도12627-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s21] 원문: "피고인의 이득액이 피고인에게 적용된 특경법 제3조 제1항 제1호의 이득액인 50억 원 이상에 해당되는 점에는 변함이 없고"

**미증명** (no_facts): 이 상습사기를 언제 시작하고 끝냈는지 적은 구절이 없다. s31의 날짜는 피고인 5의 다른 사건(확정판결)의 것이고, 참조조문의 '개정되기 전의 것' 표기는 방문판매법에 관한 것이다. 그래서 DatesOk와 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "특경법 제3조 제1항 제1호" -/
  f1 : w.law = .property
  /-- [s21] 원문: "이 사건 포괄일죄인 상습사기죄" -/
  f2 : w.base = some .habitual
  /-- [s21] 원문: "이 사건 포괄일죄인 상습사기죄" -/
  f3 : w.multi = some true
  /-- [s21] 원문: "그 이득액 합계가 2,200억 원이 넘는 다액임에 비하여 위 피해자들로 인한 이득액 합계는 5,400만 원에 불과하므로, 이를 제외하더라도" -/
  f4 : ∃ a : Won, 220000000000 < a ∧ w.acts = [⟨.cash (a - 54000000), .self, none, none, none⟩]
  /-- [s21] 원문: "그 이득액 합계가 2,200억 원이 넘는" -/
  f5 : w.exhaustive = true
  /-- [s4] 원문: "2009. 10. 23. 선고" -/
  f6 : w.lowerOn = some 20091023

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "피고인들의 판시 각 범죄사실을 유죄로 인정한 제1심판결을 그대로 유지한 조치는 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ s e : Date, w.startedNotBefore = some s → 19840101 ≤ s → w.endedOn = some e → 19840101 ≤ e → e ≤ 20091023 → Aggravated w 1 := by
  intro s e hs hs1 he he1 he2
  obtain ⟨a, ha1, hacts⟩ := hf.f4
  have k1 : (5000000000 : Won) ≤ a - 54000000 := by unfold Won at *; omega
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), a - 54000000, ?_⟩
  have hA : AmountIs w (a - 54000000) := by
    refine ⟨hf.f5, ?_⟩
    simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f3, Or.inl hf.f2⟩, Or.inr (Or.inr ⟨s, Or.inr hs, by simp only [coveredFrom, hf.f1, hf.f2]; exact hs1⟩), by simp [countedActs, hacts, sumActs, Gain.value]⟩
  by_cases hn : e < 19901231
  · have hx : ¬ (19901231 : Nat) ≤ e := Nat.not_le.mpr hn
    have hv : versionAt .property e = some ⟨19840101, [⟨1, 5000000000, 3, 7⟩, ⟨2, 1000000000, 2, 5⟩, ⟨3, 100000000, 1, 3⟩]⟩ := by
      simp [versionAt, versions, List.filter, he1, hx]
    refine ⟨⟨1, 5000000000, 2, 5⟩, hA, ?_, rfl⟩
    have hy : ¬ e < 19840101 := Nat.not_lt.mpr he1
    simp only [Applies, hf.f1, hf.f6, he]
    refine ⟨he2, ?_⟩
    simp only [lightest, hv]
    simp [versions, List.filter, hn, hy, Version.bracket, List.find?, k1, weight]
  · have hx : (19901231 : Nat) ≤ e := Nat.not_lt.mp hn
    have hv : versionAt .property e = some ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩ := by
      simp [versionAt, versions, List.filter, he1, hx]
    refine ⟨⟨1, 5000000000, 2, 5⟩, hA, ?_, rfl⟩
    have hy : ¬ e < 19840101 := Nat.not_lt.mpr he1
    simp only [Applies, hf.f1, hf.f6, he]
    refine ⟨he2, ?_⟩
    simp only [lightest, hv]
    simp [versions, List.filter, hn, hy, Version.bracket, List.find?, k1, weight]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    multi := some true
    acts := [⟨.cash (220000000001 - 54000000), .self, none, none, none⟩]
    exhaustive := true
    lowerOn := some 20091023
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨220000000001, by decide, rfl⟩, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009Do12627
