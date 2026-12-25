import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2013-09-26 선고 2011두181 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-26_2011두181.md` (sha256 `f642d1062c75ab2d…`).
문장 대장: `docs/gift45/ledger/2011두181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2011Du181

namespace I1

/-!
## 쟁점 2011두181-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s23] 원문: "이 사건 제1주식에 관한 위 원고들의 상고이유 및 이 사건 제2주식에 관한 피고 강남세무서장, 용인세무서장, 성남세무서장, 송파세무서장의 상고이유 주장은 이유 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s15] 원문: "이 사건 제1주식을 매수하여 2005. 12. 31. 위 원고들 앞으로 명의개서를 한 사실" -/
  f2 : w.asset = .share
  /-- [s15] 원문: "이 사건 제1주식을 매수하여 2005. 12. 31. 위 원고들 앞으로 명의개서를 한 사실" -/
  f3 : w.record = .shareRegister
  /-- [s15] 원문: "이 사건 제1주식을 매수하여 2005. 12. 31. 위 원고들 앞으로 명의개서를 한 사실" -/
  f4 : w.regDate = some 20051231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "제1주식의 명의신탁에는 다음과 같은 이유로 조세회피의 목적이 있었다고 보기 어렵다" -/
  a1 : ¬ w.avoidance
  /-- [s17] 원문: "소외 1과 소외 2가 이 사건 제1주식을 위 원고들에게 명의신탁한 것은" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  have _ := hf.f2
  have _ := hf.f3
  have _ := hf.f4
  have _ := ha.a2
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    record := .shareRegister
    regDate := some 20051231
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두181-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s19] 원문: "이 사건 제2주식의 명의신탁은 다음과 같은 이유로 이 사건 제1주식의 명의신탁과는 별도의 명의신탁으로서 조세회피의 목적도 있었다고 볼 수밖에 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s15] 원문: "그 매매대금을 신주인수대금으로 한 유상증자가 이루어져 2006. 2. 10.경 위 원고들 명의로 이 사건 제2주식이 발행되었으며" -/
  f2 : w.origin = .paidInIncrease
  /-- [s15] 원문: "위 원고들 명의로 이 사건 제2주식이 발행되었으며" -/
  f3 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 제2주식의 명의신탁에는 조세회피의 목적도 있었다고 봄이 타당하다" -/
  a1 : w.avoidance
  /-- [s20] 원문: "이 사건 제2주식의 명의신탁은 이 사건 제1주식의 명의신탁과는 별도의 명의신탁으로 볼 수밖에 없다" -/
  a2 : w.ownerDiffers
  /-- [s20] 원문: "위 원고들이 이 사건 제2주식을 그들 명의로 인수하는 것에 대하여 위 원고들과 소외 1, 소외 2 사이에 별도의 의사합치도 있었다고 보아야 할 것이므로" -/
  a3 : w.consent = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NewTrust w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f1
    have _ := hf.f3
    have _ := ha.a1
    have _ := ha.a2
    have _ := ha.a3
    exact Or.inr (Or.inl hf.f2)
  · intro h; rcases h with h | h
    · exact h.2 ha.a1
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    origin := .paidInIncrease
    asset := .share
    consent := some true
    avoidance := True
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두181-3 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s26] 원문: "위와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (no_facts): 제3주식이 어느 장부에 원고 1, 원고 5 이름으로 올랐는지(명의개서 여부)와 그 날짜를 말하는 구절이 없어 Recorded w를 끌어낼 수 없고 Deemed w가 나오지 않는다. 조세회피 목적은 '양도소득세를 회피할 수 있게 되었으므로 조세회피의 목적이 없었다고 보기도 어렵다'고 했다. 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s25] 원문: "소외 1이 이 사건 제3주식을 원고 1, 원고 5에게" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "소외 1이 이 사건 제3주식을 원고 1, 원고 5에게 명의신탁하였다고 봄이 상당하고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C2011Du181
