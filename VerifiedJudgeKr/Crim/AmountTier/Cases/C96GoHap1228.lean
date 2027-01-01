import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울지방법원 1997-02-24 선고 96고합1228 (특정경제범죄가중처벌등에관한법률위반(재산국외도피)·특정경제범죄가중처벌등에관한법률위반(횡령)·특정범죄가중처벌등에관한법률위반(조세))

원문: precedent-kr `형사/하급심/서울지방법원_1997-02-24_96고합1228.md` (sha256 `58f665911bcaac72…`).
문장 대장: `docs/agg3/ledger/96고합1228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C96GoHap1228

namespace I1

/-!
## 쟁점 96고합1228-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s30] 원문: "판시 각 업무상횡령의 점" -/
  f2 : w.base = some .embezzlement
  /-- [s13] 원문: "합계금 218억 4,800만 원을 빼돌려" -/
  f3 : ∃ x, w.acts = [⟨.cash 21848000000, .self, none, none, none⟩, x]
  /-- [s15] 원문: "별지 3 횡령내역(2) 기재와 같이 업무상 보관중인 위 회사의 수입금 중 합계금 132억 5,400만 원을 빼돌려" -/
  f4 : w.exhaustive = true
  /-- [s13] 원문: "입금한 것을 비롯하여 그 때부터 1992. 2. 26.경까지 사이에" -/
  f5 : w.multi = some true
  /-- [s13] 원문: "업무상 보관중인 위 회사의 수입금" -/
  f6 : w.victimsDiffer = some false
  /-- [s13] 원문: "1990. 5. 중순경" -/
  f7 : w.startedNotBefore = some 19900501
  /-- [s15] 원문: "그 때부터 1992. 12. 22.까지" -/
  f8 : w.endedOn = some 19921222
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [s15] 원문: "합계금 132억 5,400만 원을 빼돌려" -/
  f10 : ∃ x, w.acts = [x, ⟨.cash 13254000000, .self, none, none, none⟩]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "판시 각 업무상횡령의 점" -/
  a1 : w.baseCrime
  /-- [s11] 원문: "수표 뭉치를 빼내어 비자금을 조성하는 방법으로 이를 횡령하는 한편, 나머지 현금과 수표만으로 그 날의 전표와 입금현황표를 작성하고 그에 맞추어 조세근거 서류인 회계관련 장부를 작성한 다음 소득액을 허위 신고하여 조세를 포탈하기로 결의하고" -/
  a2 : w.singleIntent
  /-- [s15] 원문: "위와 같은 방법으로 드롭박스에서" -/
  a3 : w.sameMethod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  have h3 : w.acts = [⟨.cash 21848000000, .self, none, none, none⟩, ⟨.cash 13254000000, .self, none, none, none⟩] := by
    obtain ⟨x, hx⟩ := hf.f3
    obtain ⟨y, hy⟩ := hf.f10
    rw [hx] at hy ⊢
    simp only [List.cons.injEq, and_true] at hy
    rw [hy.2]
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 35102000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inr hf.f7, by simp [coveredFrom, hf.f1, hf.f2, created]⟩), by simp [countedActs, hf.f1, h3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f11]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 21848000000, .self, none, none, none⟩, ⟨.cash 13254000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedNotBefore := some 19900501
    endedOn := some 19921222
    baseCrime := True
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96고합1228-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s30] 원문: "판시 각 업무상횡령의 점" -/
  f2 : w.base = some .embezzlement
  /-- [s17] 원문: "합계금 104억 3,000만 원을 빼돌려" -/
  f3 : w.acts = [⟨.cash 10430000000, .self, none, none, none⟩]
  /-- [s17] 원문: "별지 4 횡령내역(3) 기재와 같이 업무상 보관중인 위 회사의 수입금 중 합계금 104억 3,000만 원을 빼돌려" -/
  f4 : w.exhaustive = true
  /-- [s17] 원문: "그 무렵 수차에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s17] 원문: "업무상 보관중인 위 회사의 수입금" -/
  f6 : w.victimsDiffer = some false
  /-- [s17] 원문: "1990. 3. 하순경" -/
  f7 : w.startedNotBefore = some 19900301
  /-- [s17] 원문: "그 때부터 1992. 9. 14.경까지" -/
  f8 : w.endedOn = some 19920914
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "판시 각 업무상횡령의 점" -/
  a1 : w.baseCrime
  /-- [s16] 원문: "결의한 후" -/
  a2 : w.singleIntent
  /-- [s17] 원문: "위 1항과 같은 방법으로 드롭박스에서" -/
  a3 : w.sameMethod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 10430000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inr hf.f7, by simp [coveredFrom, hf.f1, hf.f2, created]⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 10430000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedNotBefore := some 19900301
    endedOn := some 19920914
    baseCrime := True
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 96고합1228-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호"

**미증명** (no_facts): 그 연도에 포탈한 세액의 합계가 없다. 판시 제1의 나의 45억 636만 원은 있으나 함께 묶은 별지 2 순번 3의 세액이 판결문에 없고(별지 생략), '법인세를 포탈하는 등'이라고 해 세목별 액수와 기수일도 가를 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s30] 원문: "조세범처벌법 제9조 제1항 제3호(판시 각 조세포탈의 점" -/
  f2 : w.base = some .taxEvasion

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "판시 각 조세포탈의 점" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 96고합1228-4 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호"

**미증명** (no_facts): 연도별 포탈세액이 없다. 3개 연도 합계 77억 9,082만 원만 있고 별지는 생략되어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s30] 원문: "조세범처벌법 제9조 제1항 제3호(판시 각 조세포탈의 점" -/
  f2 : w.base = some .taxEvasion

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "판시 각 조세포탈의 점" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 96고합1228-5 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호"

**미증명** (no_facts): 연도별 포탈세액이 없다. 3개 연도 합계 37억 2,074만 2,470원만 있고 별지는 생략되어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "특정범죄가중처벌등에관한법를 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s30] 원문: "조세범처벌법 제9조 제1항 제3호(판시 각 조세포탈의 점" -/
  f2 : w.base = some .taxEvasion

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "판시 각 조세포탈의 점" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I5

end VJK.Crim.AmountTier.Cases.C96GoHap1228
