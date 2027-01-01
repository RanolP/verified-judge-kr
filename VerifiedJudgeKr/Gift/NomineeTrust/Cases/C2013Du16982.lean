import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2014-01-16 선고 2013두16982 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-16_2013두16982.md` (sha256 `a8b63873c7785960…`).
문장 대장: `docs/gift45/ledger/2013두16982.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2013Du16982

namespace I1

/-!
## 쟁점 2013두16982-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "원심의 사실인정과 판단을 적법하게 채택된 증거들에 비추어 살펴보더라도 거기에 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어난 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: avoidance_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s10] 원문: "코스닥 상장법인인 소외 2 회사 주식(이하 ‘이 사건 주식’이라 한다)을 매입하였고" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "이 사건 주식에 관하여 원고 명의로 명의개서가 이루어진 사실" -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식은 소외 1이 원고에게 그 명의를 신탁한 것으로 보아야 한다" -/
  a1 : w.ownerDiffers
  /-- [s16] 원문: "이 사건 명의신탁이 조세회피와 상관없는 다른 뚜렷한 목적에서 이루어졌음을 인정하기에 부족하다" -/
  a2 : w.reason = .notShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · intro h; rcases h with h | h
    · exact h.2 (by simp [ha.a2])
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    record := .shareRegister
    ownerOverall := True
    reason := .notShown }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두16982-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s17] 원문: "위와 같은 원심의 판단은 앞서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 법원은 조세회피 목적의 추정(제45조의2 제2항)과 명의자의 증명책임에 따라, 다른 뚜렷한 목적이 있었음을 인정하기에 부족하다는 이유로 단서 적용을 부정했다(s16, s17). 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다. 지금은 w.avoidance를 가정한 부분 증명만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항 제1호, 제2항" -/
  f1 : w.lawBefore = some 9916

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.avoidance → ¬ NoAvoidance w := by
  intro h
  exact not_noAvoidance_of_avoidance w (by simp [Lacks, hf.f1]) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2013Du16982
