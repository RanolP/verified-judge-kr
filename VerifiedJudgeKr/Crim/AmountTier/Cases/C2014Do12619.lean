import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2015-09-10 선고 2014도12619 (특정범죄가중처벌등에관한법률위반(조세)·특정경제범죄가중처벌등에관한법률위반(횡령)[일부인정된죄명:특정경제범죄가중처벌등에관한법률위반(배임)]·특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/대법원/대법원_2015-09-10_2014도12619.md` (sha256 `b7d61656b42763f5…`).
원심: 서울고등법원 2014-09-12 선고 2014노668, precedent-kr `형사/하급심/서울고등법원_2014-09-12_2014노668.md` (sha256 `1998272ae6781eba…`).
문장 대장: `docs/agg3/ledger/2014도12619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2014Do12619

namespace I1

/-!
## 쟁점 2014도12619-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s59] 원문: "배임행위로 인하여 취득한 재산상 이익의 가액(이득액)을 산정할 수 없는 경우에 해당한다고 보아야 함에도"

**미증명** (rule_gap): 순환: 연대보증으로 얻은 이득액을 산정할 수 있는지가 바로 다툰 점이어서 unascertainable을 전제로 받을 수 없다. 주채무자에게 보증 당시 변제능력이 있었다는 사정(s57, s58)에서 산정 불능을 끌어내는 규칙이 없고, 보증을 보증한도액으로 보는 규칙(guarantee)을 그대로 쓰면 오히려 원심과 같은 액수가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "특정경제범죄법 위반(배임)죄의 이득액 산정에 관한 법리" -/
  f1 : w.law = .property
  /-- [s59] 원문: "특정경제범죄법 위반(배임)죄" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2012. 2. 10. 법률 제11304호로 개정되기 전의 것) 제3조 제1항 제1호" -/
  f4 : w.citedOldBefore = some 20120210

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exhaustive = false → w.unascertainable → Excluded w := by
  intro he h
  exact ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inl ⟨he, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    lowerOn := some 20140912
    citedOldBefore := some 20120210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도12619-2 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s47] 원문: "특정경제범죄법 제3조의 이득액에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 위법이 없다"

**미증명** (rule_gap): 순환: 상고심에서 다툰 것은 횡령죄의 성립(제3자 영득, 불법영득의사)이다(s39~s44, s48~s50). 원천징수세액 등을 빼야 한다는 주장은 적법한 상고이유도 아니었다(s46). 유죄 판단(s41)을 baseCrime으로 받으면 다툰 점의 답을 받는 것이 된다. 횡령의 성립을 사실에서 끌어내는 규칙은 없다. 본죄의 성립을 뺀 액수 요건(하나의 죄의 액수가 제1호에 든다)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "○○ China, ○○I에 대한 각 특정경제범죄법 위반(횡령) 부분" -/
  f1 : w.law = .property
  /-- [s84] 원문: "특정경제범죄법 위반(횡령) 부분" -/
  f2 : w.base = some .embezzlement
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "피해자 ○○ China 소유 자금 7,885,498,788원을 유출하여"
  상급심이 수긍함: [s47] "위와 같은 금액을 횡령액에서 공제하지 아니한 원심의 판단에 책임주의 원칙 또는 죄형균형 원칙에 반하거나 특정경제범죄법 제3조의 이득액에 관한 법리를 오해하거나" -/
  f4 : w.acts = [⟨.cash 7885498788, .self, none, none, none⟩]
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "피고인 5에게 급여를 지급한 것처럼 가장하여 별지 범죄일람표 3 해당 부분 기재와 같이 피해자 ○○ China 소유 자금 7,885,498,788원을 유출하여"
  상급심이 수긍함: [s47] "위와 같은 금액을 횡령액에서 공제하지 아니한 원심의 판단에 책임주의 원칙 또는 죄형균형 원칙에 반하거나 특정경제범죄법 제3조의 이득액에 관한 법리를 오해하거나" -/
  f5 : w.exhaustive = true
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "2010. 5.경부터 2013. 6.경까지 피고인 5가 피해자 ○○ China에서 전혀 근무한 사실이 없음에도 불구하고 마치 실제 근무한 것처럼 관련 서류 및 회계장부를 조작하거나, 피고인 2가 별도로 급여를 받고 있음에도 불구하고 아무런 이유 없이 ‘기타 급여’ 항목을 신설하고"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f6 : w.multi = some true
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "피해자 ○○ China 소유 자금"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f7 : w.victimsDiffer = some false
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "2010. 5.경부터"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f8 : w.startedNotBefore = some 20100501
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "2013. 6.경까지"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f9 : ∃ e, w.endedOn = some e ∧ 20130601 ≤ e ∧ e ≤ 20130630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a403] 원문: "○○ China 법인자금 횡령의 점, 포괄하여"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  a2 : w.singleIntent
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a389] 원문: "관련 서류 및 회계장부를 조작하는 방법으로"
  상급심에서 파기·배척되지 않음: 죄수(포괄일죄)는 상고이유로 다투지 않았고 대법원도 문제 삼지 않았다. 다툰 것은 횡령죄의 성립, 불법영득의사, 원천징수세액 등의 공제이고 모두 배척됐다(s41, s44, s47, s50). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  a3 : w.sameMethod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Meets w 1 := by
  obtain ⟨e, hee, h1, h2⟩ := hf.f9
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 7885498788, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f5, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f6, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f7)⟩⟩, Or.inr (Or.inr ⟨_, Or.inr hf.f8, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, hf.f4, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hee, hf.f3]
    have l1 : (19840101 : Nat) ≤ e := by unfold Date at *; omega
    have m1 : ¬ e < (19840101 : Nat) := by unfold Date at *; omega
    have l2 : (19901231 : Nat) ≤ e := by unfold Date at *; omega
    have m2 : ¬ e < (19901231 : Nat) := by unfold Date at *; omega
    refine ⟨by unfold Date at *; omega, ?_⟩
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, *]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .embezzlement
    acts := [⟨.cash 7885498788, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedNotBefore := some 20100501
    endedOn := some 20130630
    lowerOn := some 20140912
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014도12619-3 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s33] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 순환: 상고심에서 다툰 것은 조세포탈죄의 성립(부정한 행위, 손금 인정)과 포탈세액의 범위다(s12~s33). "원심의 위와 같은 판단은 정당하고"(s33)를 baseCrime으로 받으면 다툰 점의 답을 받는 것이 된다. 포탈죄의 성립을 사실에서 끌어내는 규칙은 없다. 본죄의 성립을 뺀 액수 요건(2004년에 기수가 된 세액의 합계가 제1호에 든다)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "각 특정범죄가중법 위반(조세) 부분" -/
  f1 : w.law = .tax
  /-- [s33] 원문: "조세포탈죄의 성립에 관한 법리" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a374] 원문: "소득이 발생한 다음 해 5. 31.까지 이에 대한 양도소득, 종합소득 과세표준을 신고하지 아니하여, 사기나 그 밖의 부정한 행위로써 별지 범죄일람표 1 기재와 같이 2003귀속년도 합계 1,587,730,118원"
  상급심이 수긍함: [s20] "위 무상주의 양도로 인한 양도소득세도 포탈세액에 포함된다고 판단한 것은 정당하고" -/
  f4 : ∃ x, w.acts = [⟨.cash 1587730118, .self, none, none, some (.on 20040531)⟩, x]
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a383] 원문: "2004. 3.경 공소외 2 ㈜의 2003년도 법인세 과세표준을 신고함에 있어 그 금액을 누락시켜 그대로 정부의 조사결정을 거쳐 그 무렵 법인세 납부기한을 경과함으로써 법인세 12억 6,360만 원을 포탈하였다"
  상급심이 수긍함: [s33] "원심의 위와 같은 판단은 정당하고" -/
  f5 : ∃ x t, w.acts = [x, ⟨.cash 1263600000, .self, none, none, some (.on t)⟩] ∧ Date.year t = 2004
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a386] 원문: "2003귀속년도 합계 2,851,330,118원"
  상급심이 수긍함: [s33] "원심의 위와 같은 판단은 정당하고" -/
  f6 : w.exhaustive = true
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a372] 원문: "2004. 5. 31.까지 관할 세무서에 양도소득, 종합소득 과세표준 신고를 하여야 한다"
  상급심에서 파기·배척되지 않음: 피고인 1이 납세의무자이고 신고기한이 다음 해 5. 31.이라는 점은 상고이유로 다투지 않았다. 다툰 것은 부정한 행위와 포탈세액의 범위(무상주, 필요경비, 손금)이고 모두 배척됐다(s15, s20, s24, s33). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f7 : w.year = some 2004
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a372] 원문: "2004. 5. 31.까지 관할 세무서에 양도소득, 종합소득 과세표준 신고를 하여야 한다"
  상급심에서 파기·배척되지 않음: 피고인 1이 납세의무자이고 신고기한이 다음 해 5. 31.이라는 점은 상고이유로 다투지 않았다. 다툰 것은 부정한 행위와 포탈세액의 범위(무상주, 필요경비, 손금)이고 모두 배척됐다(s15, s20, s24, s33). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f8 : w.endedOn = some 20040531
  /-- [원심 서울고등법원 2014-09-12 선고 2014노668 · a372] 원문: "양도소득세, 종합소득세 납세의무자인 피고인 1"
  상급심에서 파기·배척되지 않음: 피고인 1이 납세의무자이고 신고기한이 다음 해 5. 31.이라는 점은 상고이유로 다투지 않았다. 다툰 것은 부정한 행위와 포탈세액의 범위(무상주, 필요경비, 손금)이고 모두 배척됐다(s15, s20, s24, s33). 피고인 1의 이 부분은 배임죄와 경합범이라 함께 파기되었을 뿐이다(s84). -/
  f9 : w.outsider = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Meets w 1 := by
  have key : yearSum 2004 w.acts = some 2851330118 := by
    obtain ⟨x, hx⟩ := hf.f4
    obtain ⟨y, t, hy, ht⟩ := hf.f5
    rw [hx] at hy ⊢
    simp only [List.cons.injEq, and_true] at hy
    rw [hy.2]
    simp [yearSum, TaxPeriod.due, ht, Gain.value, show Date.year 20040531 = 2004 from by decide]
  refine ⟨by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 2851330118, ⟨1, 500000000, 2, 5⟩, ⟨hf.f6, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨by rw [hf.f9]; decide, 2004, hf.f7, key, by decide⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f3]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1587730118, .self, none, none, some (.on 20040531)⟩, ⟨.cash 1263600000, .self, none, none, some (.on 20040331)⟩]
    exhaustive := true
    year := some 2004
    outsider := some false
    endedOn := some 20040531
    lowerOn := some 20140912 }

theorem consistent : Findings model := by
  refine ⟨by simp [model, World.base0], by simp [model, World.base0], by simp [model, World.base0], ⟨_, rfl⟩, ⟨_, 20040331, rfl, by decide⟩, by simp [model, World.base0], by simp [model, World.base0], by simp [model, World.base0], by simp [model, World.base0]⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2014Do12619
