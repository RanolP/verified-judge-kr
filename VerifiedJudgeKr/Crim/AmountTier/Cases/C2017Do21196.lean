import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2018-04-12 선고 2017도21196 (특정경제범죄가중처벌등에관한법률위반(사기)(일부인정된죄명:사기·사기방조)·특정경제범죄가중처벌등에관한법률위반(배임)(일부인정된죄명:업무상배임)·배임수재·배임증재·특정범죄가중처벌등에관한법률위반(허위세금계산서교부등)·뇌물공여·뇌물수수·특정범죄가중처벌등에관한법률위반(뇌물))

원문: precedent-kr `형사/대법원/대법원_2018-04-12_2017도21196.md` (sha256 `c44d6c1392405708…`).
문장 대장: `docs/agg3/ledger/2017도21196.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2017Do21196

namespace I1

/-!
## 쟁점 2017도21196-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s45] 원문: "피고인 1 등 및 피고인 9 등에 대한 특정경제범죄법 위반(사기) 부분을 무죄로 판단하였으니, 이 부분 원심판단에는 특정경제범죄법 위반(사기)죄의 이득액 산정 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (no_facts): 기성금을 두 번에 나누어 받은 사기가 하나의 죄라고 볼 단일한 범의·동일한 방법을 말한 구절이 없다. 적용할 호도 적지 않고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "특정경제범죄법 위반(사기)죄의 이득액 산정" -/
  f1 : w.law = .property
  /-- [s45] 원문: "특정경제범죄법 위반(사기)죄" -/
  f2 : w.base = some .fraud
  /-- [s42] 원문: "기성금은 2015. 4. 24. 3,770,000,000원, 2015. 9. 16. 13,067,000,000원 합계 16,837,000,000원이 지급되었다" -/
  f3 : w.acts.map (fun a => (a.gain, a.on)) = [(.cash 3770000000, some 20150424), (.cash 13067000000, some 20150916)]
  /-- [s42] 원문: "합계 16,837,000,000원이 지급되었다" -/
  f4 : w.exhaustive = true
  /-- [s42] 원문: "2015. 4. 24. 3,770,000,000원, 2015. 9. 16. 13,067,000,000원" -/
  f5 : w.multi = some true
  /-- [s43] 원문: "피해자 한국철도시설공단을 기망한 행위" -/
  f6 : w.victimsDiffer = some false
  /-- [s42] 원문: "2015. 9. 16. 13,067,000,000원" -/
  f7 : w.endedOn = some 20150916
  /-- [s4] 원문: "서울고법 2017. 11. 23. 선고" -/
  f8 : w.lowerOn = some 20171123

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원심이 피고인 1 등을 사기 부분의 공동정범으로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OneCrime w → Aggravated w 1 := by
  intro h
  have hon : ∀ a ∈ w.acts, a.on ≠ none ∧ created .property ≤ (a.on.getD 0) := by
    intro a ha'
    have hm : (a.gain, a.on) ∈ w.acts.map (fun a => (a.gain, a.on)) := List.mem_map_of_mem _ ha'
    rw [hf.f3] at hm
    simp only [List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false] at hm
    rcases hm with ⟨_, h2⟩ | ⟨_, h2⟩ <;> rw [h2] <;> decide
  have hc : countedActs w = w.acts := by
    unfold countedActs
    rw [List.filter_eq_self]
    intro a ha'
    obtain ⟨h1, h2⟩ := hon a ha'
    cases hx : a.on with
    | none => exact absurd hx h1
    | some d => rw [hx] at h2; simpa [coveredFrom, hf.f1, hf.f2] using h2
  have hs : sumActs w.acts = 16837000000 := by
    have e : sumActs w.acts = ((w.acts.map (fun a => (a.gain, a.on))).map (fun p => p.1.value)).sum := by simp [sumActs, List.map_map, Function.comp_def]
    rw [e, hf.f3]
    decide
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 16837000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨h, Or.inl (fun a ha' => (hon a ha').1), by rw [hc, hs]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f8]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    acts := [⟨.cash 3770000000, .accomplice, some 20150424, none, none⟩, ⟨.cash 13067000000, .accomplice, some 20150916, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    endedOn := some 20150916
    lowerOn := some 20171123
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017도21196-2 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s23] 원문: "사실에 대한 증명이 부족하다고 인정하여 이 부분을 무죄로 판단한 원심의 결론은 수긍할 수 있다"

**미증명** (rule_gap): 순환: 이득액이 5억 원 이상으로 증명되었는지가 다툰 점이다. 또 법원은 가액을 산정할 수 없다고 하지 않고 기준액 이상이라는 증명이 부족하다고 했는데, 규칙의 Excluded에는 증명 부족의 갈래가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "특정경제범죄법 위반(배임)죄로 가중 처벌하기 위해서는" -/
  f1 : w.law = .property
  /-- [s23] 원문: "피고인 9 등의 업무상 배임행위" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "서울고법 2017. 11. 23. 선고" -/
  f3 : w.lowerOn = some 20171123

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    lowerOn := some 20171123 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017도21196-3 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s53] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (no_facts): 수뢰액, 수수일, 죄수, 적용한 호를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(뇌물)의 점" -/
  f1 : w.law = .bribe
  /-- [s52] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(뇌물)의 점" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고법 2017. 11. 23. 선고" -/
  f3 : w.lowerOn = some 20171123

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "원심의 위와 같은 판단은 정당하다" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 20171123
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2017Do21196
