import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2020-04-29 선고 2014두2331 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-29_2014두2331.md` (sha256 `fc98fd016f5236dc…`).
문장 대장: `docs/gift45/ledger/2014두2331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2014Du2331

namespace I1

/-!
## 쟁점 2014두2331-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "원심의 판단을 기록에 비추어 살펴보더라도 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s34] 원문: "영남제분의 유상증자 과정에서 합계 25,000주(이하 ‘원고 1 명의의 1차 주식’이라고 한다)를 인수하여" -/
  f2 : w.asset = .share
  /-- [s34] 원문: "2000. 12. 31. 원고 1 명의로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister
  /-- [s34] 원문: "2000. 12. 31. 원고 1 명의로 명의개서를 마쳤다" -/
  f4 : w.regDate = some 20001231
  /-- [s18] 원문: "원심의 판단을 기록에 비추어 살펴보더라도 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 잘못이 없다" -/
  f5 : w.consent = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고 1 명의의 1차 주식은 소외인이 한국투자증권 계좌를 통해 원고 1 앞으로 명의개서한 최초의 명의신탁 주식이고" -/
  a1 : w.ownerDiffers
  /-- [s21] 원문: "이 사건 각 명의신탁에 조세회피의 목적이 없었다는 점에 관하여 원고들의 증명이 부족하다" -/
  a2 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_, ?_⟩
  · have _ := hf.f4
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · simp [Unilateral, hf.f5]
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    record := .shareRegister
    regDate := some 20001231
    ownerDiffers := True
    avoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두2331-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s22] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 명의신탁 증여의제의 조세회피목적에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어난 잘못이 없다"

**미증명** (rule_gap): 법원은 조세회피 목적이 없었다는 점에 관한 원고들의 증명이 부족하다는 원심 판단을 수긍했을 뿐이고(s21, s22), 조세회피 목적이 있었다고 적극적으로 판단한 구절은 없다. 규칙은 추정(제41조의2 제2항)과 증명책임을 명제로 옮기지 않았으므로 ¬ NoAvoidance w를 끌어낼 수 없다. (2026-12-25: 증명 부족 판단을 추정·증명책임에 따라 w.avoidance로 받기로 규칙 설명을 바꿨다. 이 쟁점은 그 방식으로 다시 옮길 후보이며 아직 옮기지 않았다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.avoidance → ¬ NoAvoidance w := by
  intro h
  exact not_noAvoidance_of_avoidance w (by simp [Lacks, hf.f1]) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2014두2331-4 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s45] 원문: "별개의 새로운 명의신탁 주식이므로, 이 사건 법률조항에 따른 과세대상이 될 수 있다"

이 판결이 스스로 세운 법리로 증명함: reacquired_with_proceeds
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s40] 원문: "우리투자증권 계좌’라고 한다)를 개설하고 투자금을 입금한 다음, 그 증권계좌를 이용하여 2001. 1. 8. 영남제분 주식 35,000주를 매수하였다가" -/
  f2 : w.origin = .initial
  /-- [s41] 원문: "남은 영남제분 주식 30,800주(이하 ‘원고 1 명의의 3차 주식’이라고 한다)에 관하여 2001. 12. 31.에 명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister
  /-- [s41] 원문: "2001. 12. 31.에 명의개서를 마쳤다" -/
  f5 : w.regDate = some 20011231
  /-- [s41] 원문: "영남제분 주식 30,800주" -/
  f6 : w.asset = .share

theorem holding (w : World) (hf : Findings w) : NewTrust w := by
  have _ := hf.f1
  have _ := hf.f4
  have _ := hf.f5
  have _ := hf.f6
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    origin := .initial
    record := .shareRegister
    regDate := some 20011231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2014두2331-5 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s49] 원문: "심리한 후 그 결과에 따라 2차 주식이 이 사건 법률조항에 따른 과세대상인지 여부를 판단하여야 한다"

**미증명** (court_undetermined): 대법원은 원고 1 명의의 2차 주식이 1차 주식의 매도대금으로 취득된 것인지(매도대금을 보관하다가 다시 입금해 매수대금으로 썼는지)를 심리하지 않았다는 이유로 파기환송했고, 과세대상인지는 결론을 내지 않았다(s49~s52).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "남은 영남제분 주식 30,648주(이하 ‘원고 1 명의의 2차 주식’이라고 한다)에 관하여 2005. 12. 31.에 명의개서를 마쳤다" -/
  f1 : w.record = .shareRegister
  /-- [s36] 원문: "2005. 12. 31.에 명의개서를 마쳤다" -/
  f2 : w.regDate = some 20051231
  /-- [s36] 원문: "영남제분 주식 30,648주" -/
  f3 : w.asset = .share

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    record := .shareRegister
    regDate := some 20051231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I7

/-!
## 쟁점 2014두2331-7 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s76] 원문: "2000. 12. 31. 원고 2 명의로 명의개서되었음을 알 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s65] 원문: "2000. 12. 31.에 원고 2 명의로 명의개서를 마쳤다" -/
  f2 : w.record = .shareRegister
  /-- [s65] 원문: "2000. 12. 31.에 원고 2 명의로 명의개서를 마쳤다" -/
  f3 : w.regDate = some 20001231
  /-- [s65] 원문: "85,094주(이하 ‘원고 2 명의의 2차 주식’이라고 한다)를 인수하여" -/
  f4 : w.asset = .share

theorem holding (w : World) (hf : Findings w) : Recorded w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := hf.f4
  simp [Recorded, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    record := .shareRegister
    regDate := some 20001231
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.Gift.NomineeTrust.Cases.C2014Du2331
