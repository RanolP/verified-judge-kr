import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2010-12-23 선고 2010도13584 (특정범죄가중처벌등에관한법률위반(뇌물)·제3자뇌물취득·변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2010-12-23_2010도13584.md` (sha256 `38f659a8c7a955a9…`).
원심: 서울고등법원 2010-09-29 선고 2010노1065, precedent-kr `형사/하급심/서울고등법원_2010-09-29_2010노1065.md` (sha256 `7310dae44f629a5a…`).
문장 대장: `docs/agg3/ledger/2010도13584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010Do13584

namespace I1

/-!
## 쟁점 2010도13584-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "같은 취지의 원심판결은 정당하다"

이 판결이 스스로 세운 법리로 증명함: deemed_official
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 3. 31. 법률 제10210호로 개정되기 전의 것) 제2조 제1항" -/
  f1 : w.law = .bribe
  /-- [s26] 원문: "피고인 2가 조합장의 직무와 관련하여 금품을 수수한" -/
  f2 : w.base = some .bribery
  /-- [s26] 원문: "공소외 1로부터 5,000만 원이 입금되어 있는 통장과 현금카드를 교부받았고" -/
  f3 : w.acts = [⟨.cash 50000000, .self, none, none, none⟩]
  /-- [s26] 원문: "공소외 1로부터 5,000만 원이 입금되어 있는 통장과 현금카드를 교부받았고" -/
  f4 : w.exhaustive = true
  /-- [s26] 원문: "공소외 1로부터 5,000만 원이 입금되어 있는 통장과 현금카드를 교부받았고" -/
  f5 : w.multi = some false
  /-- [원심 서울고등법원 2010-09-29 선고 2010노1065 · a66] 원문: "2008. 7. 7. 재건축상가 일반분양분을 우선적으로 매입하고자 피고인에게 전달하기 위하여 5,000만 원이 입금된 공소외 6 명의의 통장과 현금카드를 피고인 2에게 주었는데"
  상급심이 수긍함: [s27] "원심의 이러한 사실인정과 판단은 정당한 것으로 수긍할 수 있다" -/
  f6 : w.endedNotBefore = some 20080707
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s4] 원문: "2010. 9. 29. 선고" -/
  f8 : w.lowerOn = some 20100929

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "원심의 이러한 사실인정과 판단은 정당한 것으로 수긍할 수 있다" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ _ _ => ?_, 50000000, ⟨2, 50000000, 1, 7⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · exact Or.inr (Or.inr (Or.inl ⟨20080707, hf.f6, by decide⟩))
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 50000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 20080707
    lowerOn := some 20100929
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도13584-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "같은 취지의 원심판결은 정당하다"

**미증명** (no_facts): 이 수수에 적용한 호를 말한 구절이 없다. 원심의 형(처단형의 최하한 징역 3년 6월)에서 알 수 있는 것은 가장 무거운 죄가 제2호라는 것까지다. 3,800만 원 수수가 별개의 죄로 제3호에 드는지, 5,000만 원 수수와 한 죄로 묶여 제2호에 드는지는 두 판결문 모두 말하지 않는다. 그래서 어느 한 호로 가중처벌된다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 3. 31. 법률 제10210호로 개정되기 전의 것) 제2조 제1항" -/
  f1 : w.law = .bribe
  /-- [s31] 원문: "재건축아파트 단지의 관리업체로 선정하여 준 대가로 공소외 3을 통하여 공소외 4로부터 현금 3,800만 원을 수수한" -/
  f2 : w.base = some .bribery
  /-- [s31] 원문: "공소외 4로부터 현금 3,800만 원을 수수한 사실" -/
  f3 : w.acts = [⟨.cash 38000000, .self, none, none, none⟩]
  /-- [s31] 원문: "공소외 4로부터 현금 3,800만 원을 수수한 사실" -/
  f4 : w.exhaustive = true
  /-- [s31] 원문: "공소외 4로부터 현금 3,800만 원을 수수한 사실" -/
  f5 : w.multi = some false
  /-- [s31] 원문: "2008년 7월 중순 내지 하순경" -/
  f6 : w.endedNotBefore = some 20080701
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s4] 원문: "2010. 9. 29. 선고" -/
  f8 : w.lowerOn = some 20100929

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원심의 이러한 사실인정과 판단은 정당한 것으로 수긍할 수 있다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ n, Aggravated w n := by
  refine ⟨3, ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ _ _ => ?_, 38000000, ⟨3, 30000000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · exact Or.inr (Or.inr (Or.inl ⟨20080701, hf.f6, by decide⟩))
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f1]; intro h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f6, hf.f7, hf.f8]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 38000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedNotBefore := some 20080701
    lowerOn := some 20100929
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2010Do13584
