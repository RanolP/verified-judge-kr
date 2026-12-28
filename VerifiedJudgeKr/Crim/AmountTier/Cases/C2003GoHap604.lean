import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울중앙지방법원 2004-02-11 선고 2003고합604 (특정경제범죄가중처벌등에관한법률위반(사기·배임·횡령)·업무상횡령)

원문: precedent-kr `형사/하급심/서울중앙지방법원_2004-02-11_2003고합604.md` (sha256 `a39e9941a03a414c…`).
문장 대장: `docs/agg3/ledger/2003고합604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2003GoHap604

namespace I1

/-!
## 쟁점 2003고합604-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항"

**미증명** (no_facts): 이 피해자에게서 대출받은 횟수와 날짜가 별지 1에만 있어, 하나의 죄인지와 마지막 행위일을 정할 수 없다. 1996. 3. 18.경은 두 은행 대출을 통틀어 적은 끝 날이다. 여러 대출을 하나로 묶을 단일한 범의를 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제347조 제1항, 제30조(각 판시 제1의 가. 나. 다.의 각 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s20] 원문: "피해자 서울은행으로부터 합계 21,696,000,000원을" -/
  f3 : w.acts = [⟨.cash 21696000000, .self, none, none, none⟩]
  /-- [s20] 원문: "피해자 서울은행으로부터 합계 21,696,000,000원을" -/
  f4 : w.exhaustive = true
  /-- [s20] 원문: "피해자 서울은행으로부터 합계 21,696,000,000원을" -/
  f5 : w.victimsDiffer = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "기망행위에 의하여 대출 등이 이루어진 이상 그로써 사기죄는 성립하는 것이고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (lightest w.law 19950413 19950413 (sumActs w.acts)).map (·.num) = some 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_⟩
  rw [hf.f1, hf.f3]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    acts := [⟨.cash 21696000000, .self, none, none, none⟩]
    exhaustive := true
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003고합604-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항"

**미증명** (no_facts): 이 피해자에게서 대출받은 횟수와 날짜가 별지 1에만 있어, 하나의 죄인지와 마지막 행위일을 정할 수 없다. 1996. 3. 18.경은 두 은행 대출을 통틀어 적은 끝 날이다. 
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제347조 제1항, 제30조(각 판시 제1의 가. 나. 다.의 각 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s20] 원문: "피해자 대동은행으로부터 5,000,000,000원을" -/
  f3 : w.acts = [⟨.cash 5000000000, .self, none, none, none⟩]
  /-- [s20] 원문: "피해자 대동은행으로부터 5,000,000,000원을" -/
  f4 : w.exhaustive = true
  /-- [s20] 원문: "피해자 대동은행으로부터 5,000,000,000원을" -/
  f5 : w.victimsDiffer = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "기망행위에 의하여 대출 등이 이루어진 이상 그로써 사기죄는 성립하는 것이고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (lightest w.law 19950413 19950413 (sumActs w.acts)).map (·.num) = some 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_⟩
  rw [hf.f1, hf.f3]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    acts := [⟨.cash 5000000000, .self, none, none, none⟩]
    exhaustive := true
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003고합604-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제347조 제1항, 제30조(각 판시 제1의 가. 나. 다.의 각 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s22] 원문: "보증채무 5,560,000,000원을 부담하도록 함으로써 동액 상당의 재산상 이익을 취득하고" -/
  f3 : w.acts = [⟨.guarantee 5560000000, .self, none, none, none⟩]
  /-- [s22] 원문: "보증채무 5,560,000,000원을 부담하도록 함으로써 동액 상당의 재산상 이익을 취득하고" -/
  f4 : w.exhaustive = true
  /-- [s22] 원문: "보증채무 5,560,000,000원을 부담하도록 함으로써 동액 상당의 재산상 이익을 취득하고" -/
  f5 : w.multi = some false
  /-- [s22] 원문: "피해자 대한보증보험(주)" -/
  f6 : w.victimsDiffer = some false
  /-- [s22] 원문: "1995. 8. 5. 서울 종로구 연지동" -/
  f7 : w.endedOn = some 19950805
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "기망행위에 의하여 대출 등이 이루어진 이상 그로써 사기죄는 성립하는 것이고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 5560000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f6] at h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    acts := [⟨.guarantee 5560000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    victimsDiffer := some false
    endedOn := some 19950805
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003고합604-4 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제347조 제1항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제347조 제1항, 제30조(각 판시 제1의 가. 나. 다.의 각 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s24] 원문: "무보증사모회사채 인수대금 6,000,000,000원을 교부받아 이를 편취하고" -/
  f3 : w.acts = [⟨.cash 6000000000, .self, none, none, none⟩]
  /-- [s24] 원문: "무보증사모회사채 인수대금 6,000,000,000원을 교부받아 이를 편취하고" -/
  f4 : w.exhaustive = true
  /-- [s24] 원문: "무보증사모회사채 인수대금 6,000,000,000원을 교부받아 이를 편취하고" -/
  f5 : w.multi = some false
  /-- [s24] 원문: "피해자 한국생명보험(주)" -/
  f6 : w.victimsDiffer = some false
  /-- [s24] 원문: "1995. 12. 22. 서울 중구 남대문로" -/
  f7 : w.endedOn = some 19951222
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "기망행위에 의하여 대출 등이 이루어진 이상 그로써 사기죄는 성립하는 것이고" -/
  a1 : w.baseCrime

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 6000000000, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by intro _ h; rw [hf.f6] at h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    acts := [⟨.cash 6000000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    victimsDiffer := some false
    endedOn := some 19951222
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2003고합604-5 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 포괄하여 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항"

**미증명** (no_facts): "포괄하여"라는 결론만 있고 범의의 단일성·방법의 동일성을 말한 구절이 없다. 또 마지막 행위가 "1996. 8. 일자불상경"이고 제1심이라 원심 선고일이 없는데, 규칙은 끝난 날의 하한만 알고 lowerOn이 비면 시행본을 정하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 포괄하여 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제356조, 제355조 제2항, 제30조(각 판시 제2의 업무상배임의 점" -/
  f2 : w.base = some .breach
  /-- [s38] 원문: "(주)H에게 합계 31,078,685,407원을, (주)I에게 합계 10,007,522,400원을, (주)J에게 합계 16,124,455,110원을, (주)K에게 합계 31,704,162,188원을, (주)L에게 합계 15,400,000,000원을 각 대여하여" -/
  f3 : w.acts = [⟨.cash 31078685407, .self, none, none, none⟩, ⟨.cash 10007522400, .self, none, none, none⟩, ⟨.cash 16124455110, .self, none, none, none⟩, ⟨.cash 31704162188, .self, none, none, none⟩, ⟨.cash 15400000000, .self, none, none, none⟩]
  /-- [s38] 원문: "(주)E에게 합계 104,314,825,105원 상당의 재산상 손해를 가하고" -/
  f4 : w.exhaustive = true
  /-- [s38] 원문: "(주)E에게 합계 104,314,825,105원 상당의 재산상 손해를 가하고" -/
  f5 : w.victimsDiffer = some false
  /-- [s38] 원문: "1995. 8. 31.경부터 1996. 8. 일자불상경까지" -/
  f6 : w.startedOn = some 19950831
  /-- [s38] 원문: "1996. 8. 일자불상경까지" -/
  f7 : w.endedNotBefore = some 19960801
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s90] 원문: "이 사건 계열사 자금지원 행위는 법률상 당연히 배임죄를 구성한다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (OneCrime w → AmountIs w 104314825105) ∧ (lightest w.law 19950831 19950831 104314825105).map (·.num) = some 1 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_, by rw [hf.f1]; decide⟩
  intro h
  refine ⟨hf.f4, ?_⟩
  simp only [hf.f1]
  exact ⟨h, Or.inr (Or.inr ⟨19950831, Or.inl hf.f6, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f3, sumActs, Gain.value]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    acts := [⟨.cash 31078685407, .self, none, none, none⟩, ⟨.cash 10007522400, .self, none, none, none⟩, ⟨.cash 16124455110, .self, none, none, none⟩, ⟨.cash 31704162188, .self, none, none, none⟩, ⟨.cash 15400000000, .self, none, none, none⟩]
    exhaustive := true
    victimsDiffer := some false
    startedOn := some 19950831
    endedNotBefore := some 19960801
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2003고합604-6 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s62] 원문: "각 포괄하여 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제356조, 제355조 제1항"

**미증명** (rule_gap): 순환: 조성 부서·목적·태양에 따라 별개의 죄인지(공소시효)를 다투었고 s99의 단일한 범의·동일한 피해법익이 그 답이므로 전제로 받지 않는다. 받더라도 법원은 "그 조성 방법 및 태양은 다르지만" 목적이 같다는 이유로 포괄일죄라고 했는데, 규칙의 Merged는 방법의 동일성(sameMethod)을 요구해 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "각 포괄하여 특정경제범죄가중처벌등에관한법률 제3조 제1항 제1호, 형법 제356조, 제355조 제1항" -/
  f1 : w.law = .property
  /-- [s62] 원문: "형법 제356조, 제355조 제1항, 제30조(각 판시 제3의 업무상횡령의 점" -/
  f2 : w.base = some .embezzlement
  /-- [s41] 원문: "총 373회에 걸쳐 같은 방법으로 회사자금 10,215,801,029원을 인출하여" -/
  f3 : w.acts = [⟨.cash 10215801029, .self, none, none, none⟩]
  /-- [s41] 원문: "총 373회에 걸쳐 같은 방법으로 회사자금 10,215,801,029원을 인출하여" -/
  f4 : w.exhaustive = true
  /-- [s41] 원문: "총 373회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s99] 원문: "위 부외자금은 E의 소유로서" -/
  f6 : w.victimsDiffer = some false
  /-- [s41] 원문: "1993. 7. 9.경" -/
  f7 : w.startedOn = some 19930709
  /-- [s41] 원문: "1996. 6. 11.경까지" -/
  f8 : w.endedOn = some 19960611
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "사적용도에 임의소비하여 이를 횡령하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OneCrime w → Aggravated w 1 := by
  intro h
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 10215801029, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨h, Or.inr (Or.inr ⟨19930709, Or.inl hf.f7, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .embezzlement
    acts := [⟨.cash 10215801029, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedOn := some 19930709
    endedOn := some 19960611
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I6

end VJK.Crim.AmountTier.Cases.C2003GoHap604
