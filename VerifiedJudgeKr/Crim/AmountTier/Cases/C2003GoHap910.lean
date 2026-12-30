import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울지방법원 2003-12-17 선고 2003고합910 (특정범죄가중처벌등에관한법률위반(뇌물))

원문: precedent-kr `형사/하급심/서울지방법원_2003-12-17_2003고합910.md` (sha256 `21d5995f64aa2317…`).
문장 대장: `docs/agg3/ledger/2003고합910.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2003GoHap910

namespace I1

/-!
## 쟁점 2003고합910-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "판시 제1항의 제3자뇌물취득의 점 : 특정범죄가중처벌등에관한법률 제2조 제1항 제1호, 형법 제130조"

**미증명** (rule_gap): 순환: 상가를 할인받아 분양받게 한 것이 할인금 상당액의 뇌물인지가 다툰 점이다(s41). 인정사실은 2억 3,100만 원짜리 2구좌를 6,300만 원씩 할인했다는 것이고(s44), 할인액 1억 2,600만 원을 이익의 가액으로 본 것은 법원의 평가다(s45). 할인액을 가액으로 정하는 규칙이 Gain에 없어 재료만으로는 액수가 서지 않는다. 부정한 청탁과 직무관련성도 다툰 점이어서 baseCrime을 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제1호" -/
  f1 : w.law = .bribe
  /-- [s20] 원문: "형법 제130조" -/
  f2 : w.base = some .bribery
  /-- [s10] 원문: "같은 해 9. 7." -/
  f3 : w.endedOn = some 20010907
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.citedOldBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AmountIs w 126000000 → Meets w 1 := by
  intro hA
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ _ _ => Or.inr (Or.inl ⟨20010907, hf.f3, by decide⟩), 126000000, ⟨1, 50000000, 2, 10⟩, hA, ?_, rfl⟩
  simp only [Applies, hf.f1, hf.f3, hf.f4, hf.f5]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    endedOn := some 20010907 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003고합910-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s21] 원문: "판시 제2항의 뇌물수수의 점 : 특정범죄가중처벌등에관한법률 제2조 제1항 제2호, 형법 제129조 제1항"

**미증명** (no_facts): 제1심 판결이라 원심 선고일이 없고 받은 날도 '2002. 4. 말경에서 같은 해 5. 초순경 사이'뿐이다. 2006. 3. 30. 시행본에서는 1,000만 원이 가중처벌 대상이 아니므로 재판시를 모르면 제2호가 서지 않는다. 판결 자신의 선고일은 대장의 문장에 없어 출처로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s21] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "현금 1,000만 원을 교부받아" -/
  f3 : w.acts = [⟨.cash 10000000, .self, none, none, none⟩]
  /-- [s11] 원문: "즉석에서 그 사례금 명목으로 현금 1,000만 원을 교부받아" -/
  f4 : w.exhaustive = true
  /-- [s11] 원문: "즉석에서 그 사례금 명목으로 현금 1,000만 원을 교부받아" -/
  f5 : w.multi = some false
  /-- [s11] 원문: "2002. 4. 말경에서 같은 해 5. 초순경 사이" -/
  f6 : w.endedNotBefore = some 20020401
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "현금 1,000만 원을 교부받아 그 직무에 관하여 뇌물을 수수한 것이다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ j, w.lowerOn = some j → 20020401 ≤ j → j < 20060330 → Aggravated w 2 := by
  intro j hj h1 h2
  have k0 : ¬ (20060330 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ _ _ => Or.inr (Or.inr (Or.inl ⟨20020401, hf.f6, by decide⟩)), 10000000, ⟨2, 10000000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f6, hj]
    exact ⟨h1, by simp [lightest, versionAt, versions, List.filter, k0, Version.bracket, List.find?], by simp [versions, List.filter, k0]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 10000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 20020401
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2003GoHap910
