import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-06-30 선고 2010도10968 (특정범죄가중처벌등에관한법률위반(알선수재)·특정범죄가중처벌등에관한법률위반(조세)·증권거래법위반)

원문: precedent-kr `형사/대법원/대법원_2011-06-30_2010도10968.md` (sha256 `a5230da090022bcf…`).
원심: 서울고등법원 2010-08-06 선고 2010노565, precedent-kr `형사/하급심/서울고등법원_2010-08-06_2010노565.md` (sha256 `80620134bd0ceda5…`).
문장 대장: `docs/agg3/ledger/2010도10968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010Do10968

namespace I1

/-!
## 쟁점 2010도10968-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s50] 원문: "① 2003. 9.경 차명주식 증여에 따른 증여세의 포탈로 인한 구 특가법 위반(조세)죄"

이 판결이 스스로 세운 법리로 증명함: tax_no_deduction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것, 이하 ‘구 특가법’이라 한다) 제8조 제1항 위반 여부를 판단하였다" -/
  f1 : w.law = .tax
  /-- [s20] 원문: "증여세를 포탈한 경우" -/
  f2 : w.base = some .taxEvasion
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a244] 원문: "355,016,000원"
  상급심이 수긍함: [s21] "원심의 위와 같은 판단은 정당하고" -/
  f3 : (w.acts[0]?).map (·.gain) = some (.cash 355016000)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a245] 원문: "595,356,800원"
  상급심이 수긍함: [s21] "원심의 위와 같은 판단은 정당하고" -/
  f4 : (w.acts[1]?).map (·.gain) = some (.cash 595356800)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a246] 원문: "430,551,680원"
  상급심이 수긍함: [s21] "원심의 위와 같은 판단은 정당하고" -/
  f5 : (w.acts[2]?).map (·.gain) = some (.cash 430551680)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a525] 원문: "12 3인에게 물려주기로 하였는데"
  상급심이 수긍함: [s21] "원심의 위와 같은 판단은 정당하고" -/
  f6 : w.acts.length = 3
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a196] 원문: "2003년에 기수에 이르렀으므로"
  상급심이 수긍함: [s50] "조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f7 : ∀ x ∈ w.acts, ∃ t, x.period = some (.on t) ∧ Date.year t = 2003
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a249] 원문: "합계 1,380,924,480원에 이르는 점을 인정할 수 있다"
  상급심이 수긍함: [s21] "원심의 위와 같은 판단은 정당하고" -/
  f8 : w.exhaustive = true
  /-- [s50] 원문: "조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f9 : w.year = some 2003
  /-- [s50] 원문: "조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f10 : ∃ e, w.endedOn = some e ∧ Date.year e = 2003
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f11 : w.lowerOn = some 20100806
  /-- [s19] 원문: "피고인의 자녀들의 대리인으로서" -/
  f12 : w.outsider = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "증여세의 과세표준이나 세액을 신고하지 아니하여 증여세를 포탈한 경우" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  have key : yearSum 2003 w.acts = some 1380924480 := by
    obtain ⟨x, y, z, hl, g0, g1, g2⟩ := acts_gains_three _ _ _ _ hf.f3 hf.f4 hf.f5 hf.f6
    have hp := hf.f7
    rw [hl] at hp ⊢
    simp at hp
    obtain ⟨⟨d1, p1, y1⟩, ⟨d2, p2, y2⟩, ⟨d3, p3, y3⟩⟩ := hp
    simp [yearSum, p1, p2, p3, TaxPeriod.due, y1, y2, y3, g0, g1, g2, Gain.value]
  obtain ⟨e, hee, he⟩ := hf.f10
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1380924480, ⟨1, 500000000, 2, 5⟩, ⟨hf.f8, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨by simp [hf.f12], 2003, hf.f9, key, by decide⟩
  · simp only [Applies, hf.f1, hee, hf.f11]
    suffices big : ∀ e : Nat, e / 10000 = 2003 → e ≤ 20100806 ∧ some ⟨1, 500000000, 2, 5⟩ = lightest .tax e 20100806 1380924480 from big e he
    clear he hee e
    intro e he
    have l0 : (19660326 : Nat) ≤ e := by omega
    have m0 : ¬ e < (19660326 : Nat) := by omega
    have l1 : (19801218 : Nat) ≤ e := by omega
    have m1 : ¬ e < (19801218 : Nat) := by omega
    have l2 : (19901231 : Nat) ≤ e := by omega
    have m2 : ¬ e < (19901231 : Nat) := by omega
    have l3 : ¬ (20060330 : Nat) ≤ e := by omega
    have m3 : e < (20060330 : Nat) := by omega
    refine ⟨by omega, ?_⟩
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, *]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 355016000, .self, none, none, some (.on 20031231)⟩, ⟨.cash 595356800, .self, none, none, some (.on 20031231)⟩, ⟨.cash 430551680, .self, none, none, some (.on 20031231)⟩]
    exhaustive := true
    year := some 2003
    endedOn := some 20031231
    lowerOn := some 20100806
    outsider := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0, Date.year]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도10968-2 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s52] 원문: "그 포탈세액이 5억 원 미만이어서 구 특가법 제8조 제1항으로 처벌할 수 없고"

이 판결이 스스로 세운 법리로 증명함: gift_filing_term, gift_tax_rate, unfiled_completion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "구 특가법 제8조 제1항" -/
  f1 : w.law = .tax
  /-- [s52] 원문: "유상증자에 따른 증여세 포탈의 공소사실" -/
  f2 : w.base = some .taxEvasion
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a267] 원문: "50,000,000원(= 5,000원 × 10,000주)"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f3 : (w.acts[0]?).map (·.gain) = some (.giftTax 50000000)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a268] 원문: "74,000,000원(= 5,000원 × 14,800주)"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f4 : (w.acts[1]?).map (·.gain) = some (.giftTax 74000000)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a269] 원문: "그로부터 계산한 증여세액 합계액이"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f5 : w.exhaustive = true
  /-- [s52] 원문: "포탈범행의 기수시기가 속하는 연도가 2004년으로서" -/
  f6 : w.year = some 2004
  /-- [s52] 원문: "포탈범행의 기수시기가 속하는 연도가 2004년으로서" -/
  f7 : ∃ e, w.endedOn = some e ∧ Date.year e = 2004
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f8 : w.lowerOn = some 20100806
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a199] 원문: "14의 대리인으로서"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f9 : w.outsider = some false
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a269] 원문: "58,150,000원(= 5,000원 × 11,630주)"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f10 : (w.acts[2]?).map (·.gain) = some (.giftTax 58150000)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a525] 원문: "12 3인에게 물려주기로 하였는데"
  상급심이 수긍함: [s53] "원심의 조치는 정당하고" -/
  f11 : w.acts.length = 3
  /-- [s52] 원문: "2003. 12. 26. 자 유상증자에 따른 증여세 포탈의 공소사실" -/
  f12 : ∀ x ∈ w.acts, x.period = some (.giftUnfiled 2003 12 26)

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  have key : yearSum 2004 w.acts = some 18215000 := by
    obtain ⟨x, y, z, hl, g0, g1, g2⟩ := acts_gains_three _ _ _ _ hf.f3 hf.f4 hf.f10 hf.f11
    have hp := hf.f12
    rw [hl] at hp ⊢
    simp at hp
    obtain ⟨p1, p2, p3⟩ := hp
    simp only [yearSum, p1, p2, p3, g0, g1, g2, Gain.value]
    decide
  obtain ⟨e, hee, he⟩ := hf.f7
  refine ⟨(by unfold DomesticOk; rw [hf.f1]; intro h; cases h), Or.inl ⟨18215000, ⟨hf.f5, ?_⟩, ?_⟩⟩
  · simp only [hf.f1]
    exact ⟨by simp [hf.f9], 2004, hf.f6, key, by decide⟩
  · simp only [Applies, hf.f1, hee, hf.f8]
    suffices big : ∀ e : Nat, e / 10000 = 2004 → e ≤ 20100806 ∧ none = lightest .tax e 20100806 18215000 from big e he
    clear he hee e
    intro e he
    have l0 : (19660326 : Nat) ≤ e := by omega
    have m0 : ¬ e < (19660326 : Nat) := by omega
    have l1 : (19801218 : Nat) ≤ e := by omega
    have m1 : ¬ e < (19801218 : Nat) := by omega
    have l2 : (19901231 : Nat) ≤ e := by omega
    have m2 : ¬ e < (19901231 : Nat) := by omega
    have l3 : ¬ (20060330 : Nat) ≤ e := by omega
    have m3 : e < (20060330 : Nat) := by omega
    refine ⟨by omega, ?_⟩
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, *]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.giftTax 50000000, .self, none, none, some (.giftUnfiled 2003 12 26)⟩, ⟨.giftTax 74000000, .self, none, none, some (.giftUnfiled 2003 12 26)⟩, ⟨.giftTax 58150000, .self, none, none, some (.giftUnfiled 2003 12 26)⟩]
    exhaustive := true
    year := some 2004
    outsider := some false
    endedOn := some 20040326
    lowerOn := some 20100806 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0, Date.year]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010도10968-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s50] 원문: "③ 2006. 7.경 합병을 통한 우회상장에 따른 의제증여세의 포탈과 2006년 차명주식 양도에 따른 양도소득세의 포탈로 인한 구 특가법 위반(조세)죄"

**미증명** (no_facts): 순환: 피고인의 상고이유가 본죄의 성립(사기 기타 부정한 행위, 범의)을 다투었으므로 baseCrime을 전제로 받지 않았다. 액수·연도·호의 요건(Meets w 1)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것, 이하 ‘구 특가법’이라 한다) 제8조 제1항 위반 여부를 판단하였다" -/
  f1 : w.law = .tax
  /-- [s29] 원문: "의제증여세의 포탈범행" -/
  f2 : w.base = some .taxEvasion
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a408] 원문: "1,479,003,743원"
  상급심이 수긍함: [s55] "원심의 위와 같은 판단은 사실심 법관의 합리적 자유심증에 따른 것으로 수긍이 가고" -/
  f3 : (w.acts[0]?).map (·.gain) = some (.cash 1479003743)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a409] 원문: "2,383,873,628원"
  상급심이 수긍함: [s55] "원심의 위와 같은 판단은 사실심 법관의 합리적 자유심증에 따른 것으로 수긍이 가고" -/
  f4 : (w.acts[1]?).map (·.gain) = some (.cash 2383873628)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a410] 원문: "1,763,393,312원"
  상급심이 수긍함: [s55] "원심의 위와 같은 판단은 사실심 법관의 합리적 자유심증에 따른 것으로 수긍이 가고" -/
  f5 : (w.acts[2]?).map (·.gain) = some (.cash 1763393312)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a525] 원문: "12 3인에게 물려주기로 하였는데"
  상급심이 수긍함: [s35] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고" -/
  f6 : w.acts.length = 3
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a202] 원문: "2007. 1. 3.까지 피고인이 의제증여세를 신고하지 아니함으로써 그 다음날 의제증여세 포탈행위가 기수에 이르렀고"
  상급심이 수긍함: [s50] "판단한 조치는 정당하고" -/
  f7 : ∀ x ∈ w.acts, x.period = some (.on 20070104)
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a410] 원문: "합계 5,626,270,683원에 이른다고 할 수 있다"
  상급심이 수긍함: [s55] "원심의 위와 같은 판단은 사실심 법관의 합리적 자유심증에 따른 것으로 수긍이 가고" -/
  f8 : w.exhaustive = true
  /-- [s50] 원문: "조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f9 : w.year = some 2007
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a202] 원문: "2007. 1. 3.까지 피고인이 의제증여세를 신고하지 아니함으로써 그 다음날 의제증여세 포탈행위가 기수에 이르렀고"
  상급심이 수긍함: [s50] "판단한 조치는 정당하고" -/
  f10 : w.endedOn = some 20070104
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f11 : w.lowerOn = some 20100806
  /-- [원심 서울고등법원 2010-08-06 선고 2010노565 · a548] 원문: "제반 법률행위를 대리하여 왔다"
  상급심이 수긍함: [s35] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고" -/
  f12 : w.outsider = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Meets w 1 := by
  have key : yearSum 2007 w.acts = some 5626270683 := by
    obtain ⟨x, y, z, hl, g0, g1, g2⟩ := acts_gains_three _ _ _ _ hf.f3 hf.f4 hf.f5 hf.f6
    have hp := hf.f7
    rw [hl] at hp ⊢
    simp at hp
    obtain ⟨p1, p2, p3⟩ := hp
    simp [yearSum, p1, p2, p3, TaxPeriod.due, Date.year, g0, g1, g2, Gain.value]
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 5626270683, ⟨1, 1000000000, 2, 5⟩, ⟨hf.f8, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨by simp [hf.f12], 2007, hf.f9, key, by decide⟩
  · simp only [Applies, hf.f1, hf.f10, hf.f11]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1479003743, .self, none, none, some (.on 20070104)⟩, ⟨.cash 2383873628, .self, none, none, some (.on 20070104)⟩, ⟨.cash 1763393312, .self, none, none, some (.on 20070104)⟩]
    exhaustive := true
    year := some 2007
    endedOn := some 20070104
    lowerOn := some 20100806
    outsider := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0, Date.year]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2010Do10968
