import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2006-05-26 선고 2006도1614 (특정경제범죄가중처벌등에관한법률위반(사기)·사기·유사수신행위의규제에관한법률위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-05-26_2006도1614.md` (sha256 `40e32fd9bf03f851…`).
원심: 서울고등법원 2006-02-08 선고 2005노177, precedent-kr `형사/하급심/서울고등법원_2006-02-08_2005노177.md` (sha256 `2fc9ad2f3ba89440…`).
문장 대장: `docs/agg3/ledger/2006도1614.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2006Do1614

namespace I1

/-!
## 쟁점 2006도1614-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 특경법 제3조 제1항 소정의 이득액에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 원심에도 이 죄의 이득액은 '50억 원 이상'이라는 구간만 있고 피해자별 액수와 범행일이 없다(별지 생략, 제1심판결 인용). 구간은 액수를 적용한 결론이라 사실로 옮기지 않았다. 포괄일죄로 볼 범의의 단일성을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s8] 원문: "판시 각 사기의 범죄사실" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "2006. 2. 8. 선고" -/
  f3 : w.lowerOn = some 20060208

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20060208
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도1614-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 특경법 제3조 제1항 소정의 이득액에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 원심에도 이 죄의 이득액은 '5억 원 이상 50억 원 미만'이라는 구간만 있고 피해자별 액수와 범행일이 없다(별지 생략, 제1심판결 인용). 구간은 액수를 적용한 결론이라 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s8] 원문: "판시 각 사기의 범죄사실" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "2006. 2. 8. 선고" -/
  f3 : w.lowerOn = some 20060208

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20060208
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006도1614-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 특경법 제3조 제1항 소정의 이득액에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 원심에도 이 죄의 이득액은 '5억 원 이상 50억 원 미만'이라는 구간만 있고 피해자별 액수와 범행일이 없다(별지 생략, 제1심판결 인용). 구간은 액수를 적용한 결론이라 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s8] 원문: "판시 각 사기의 범죄사실" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "2006. 2. 8. 선고" -/
  f3 : w.lowerOn = some 20060208

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20060208
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2006도1614-4 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s11] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 특경법 제3조 제1항 소정의 이득액에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 피해자마다 따로 기망했다는 구절(separateActs)과 피해법익이 동일하다고 볼 사정이 없다는 구절(¬ sharedInterest)이 없다. 두 가지가 서면 가중처벌에서 빠진다는 데까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s8] 원문: "판시 각 사기의 범죄사실" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "2006. 2. 8. 선고" -/
  f3 : w.lowerOn = some 20060208
  /-- [원심 서울고등법원 2006-02-08 선고 2005노177 · a171] 원문: "이득액 5억 원 미만 사기의 점"
  상급심이 수긍함: [s8] "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  f4 : w.eachBelow = some 500000000
  /-- [원심 서울고등법원 2006-02-08 선고 2005노177 · a173] 원문: "공소외 8에 대한 투자금 사기 부분) : 각"
  상급심이 수긍함: [s8] "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  f5 : w.victimsDiffer = some true
  /-- [원심 서울고등법원 2006-02-08 선고 2005노177 · a173] 원문: "공소외 8에 대한 투자금 사기 부분) : 각"
  상급심이 수긍함: [s8] "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  f6 : w.multi = some true
  /-- [원심 서울고등법원 2006-02-08 선고 2005노177 · a206] 원문: "2002. 1.경"
  상급심이 수긍함: [s8] "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  f7 : w.endedNotBefore = some 20020101
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.endedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.separateActs = some true → ¬ w.sharedInterest → Excluded w := by
  intro hs hn
  refine ⟨(by unfold DomesticOk; rw [hf.f1]; intro h; cases h), Or.inr (Or.inl ⟨Or.inl ⟨hf.f1, ⟨_, hf.f2, by decide⟩, hf.f5, Or.inl hs, hn⟩, _, hf.f4, ?_⟩)⟩
  simp only [Applies, hf.f1, hf.f3, hf.f7, hf.f8]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20060208
    eachBelow := some 500000000
    victimsDiffer := some true
    multi := some true
    endedNotBefore := some 20020101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.AmountTier.Cases.C2006Do1614
