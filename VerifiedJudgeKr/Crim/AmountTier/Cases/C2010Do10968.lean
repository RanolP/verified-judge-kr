import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-06-30 선고 2010도10968 (특정범죄가중처벌등에관한법률위반(알선수재)·특정범죄가중처벌등에관한법률위반(조세)·증권거래법위반)

원문: precedent-kr `형사/대법원/대법원_2011-06-30_2010도10968.md` (sha256 `a5230da090022bcf…`).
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

**미증명** (no_facts): 판결문이 2003년에 기수가 된 증여세의 포탈세액(자녀별 세액과 그 합계)과 적용한 호를 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것, 이하 ‘구 특가법’이라 한다) 제8조 제1항 위반 여부를 판단하였다" -/
  f1 : w.law = .tax
  /-- [s20] 원문: "증여세를 포탈한 경우" -/
  f2 : w.base = some .taxEvasion
  /-- [s50] 원문: "그 신고기한의 종기이자 조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f3 : w.year = some 2003
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f4 : w.lowerOn = some 20100806
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것" -/
  f5 : w.citedOldBefore = some 20100101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원심의 위와 같은 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    year := some 2003
    lowerOn := some 20100806
    citedOldBefore := some 20100101
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도10968-2 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s52] 원문: "그 포탈세액이 5억 원 미만이어서 구 특가법 제8조 제1항으로 처벌할 수 없고"

**미증명** (rule_gap): 액수가 "5억 원 미만"이라는 상한으로만 적혀 있다. Excluded의 첫 갈래는 정확한 액수(AmountIs)를, 상한을 받는 둘째 갈래(EachUnder)는 조세 아닌 조항을 요구한다. 또 기수 연도(2004년)만 알고 날을 몰라 Applies의 어느 갈래에도 맞지 않는다(2004년과 원심 선고일 사이에 기준액이 2억 원에서 5억 원으로 바뀌어 endedNotBefore 갈래도 서지 않는다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "구 특가법 제8조 제1항으로 처벌할 수 없고" -/
  f1 : w.law = .tax
  /-- [s52] 원문: "유상증자에 따른 증여세 포탈의 공소사실" -/
  f2 : w.base = some .taxEvasion
  /-- [s52] 원문: "포탈범행의 기수시기가 속하는 연도가 2004년으로서" -/
  f3 : w.year = some 2004
  /-- [s52] 원문: "그 포탈세액이 5억 원 미만이어서" -/
  f4 : w.eachBelow = some 500000000
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f5 : w.lowerOn = some 20100806

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ ∃ y b j, w.year = some y ∧ w.eachBelow = some b ∧ w.lowerOn = some j ∧ ∀ (e : Nat) (a : Won), Date.year e = y → a < b → lightest w.law e j a = none := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], 2004, 500000000, 20100806, hf.f3, hf.f4, hf.f5, ?_⟩
  intro e a he ha
  simp only [Date.year] at he
  have h1 : (19660326 : Nat) ≤ e := by omega
  have h2 : (19801218 : Nat) ≤ e := by omega
  have h3 : (19901231 : Nat) ≤ e := by omega
  have h4 : ¬ (20060330 : Nat) ≤ e := by omega
  have h5 : ¬ e < (19660326 : Nat) := by omega
  have h6 : ¬ e < (19801218 : Nat) := by omega
  have h7 : ¬ e < (19901231 : Nat) := by omega
  have h8 : e < (20060330 : Nat) := by omega
  have h9 : ¬ (500000000 : Int) ≤ a := Int.not_le.mpr ha
  have h10 : ¬ (1000000000 : Int) ≤ a := fun h => h9 (Int.le_trans (by decide) h)
  rw [hf.f1]
  by_cases h : (200000000 : Int) ≤ a <;>
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, *]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    year := some 2004
    eachBelow := some 500000000
    lowerOn := some 20100806 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010도10968-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s50] 원문: "③ 2006. 7.경 합병을 통한 우회상장에 따른 의제증여세의 포탈과 2006년 차명주식 양도에 따른 양도소득세의 포탈로 인한 구 특가법 위반(조세)죄"

**미증명** (no_facts): 판결문이 2007년에 기수가 된 의제증여세의 포탈세액과 적용한 호를 적지 않았다("그 판시 의제증여세액"이라고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것, 이하 ‘구 특가법’이라 한다) 제8조 제1항 위반 여부를 판단하였다" -/
  f1 : w.law = .tax
  /-- [s29] 원문: "의제증여세의 포탈범행" -/
  f2 : w.base = some .taxEvasion
  /-- [s50] 원문: "그 신고기한의 종기이자 조세포탈의 기수시기를 각 2003년, 2004년 및 2007년으로 달리하는" -/
  f3 : w.year = some 2007
  /-- [s4] 원문: "서울고법 2010. 8. 6. 선고" -/
  f4 : w.lowerOn = some 20100806
  /-- [s19] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것" -/
  f5 : w.citedOldBefore = some 20100101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    year := some 2007
    lowerOn := some 20100806
    citedOldBefore := some 20100101
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2010Do10968
