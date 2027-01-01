import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-12-13 선고 2017두39419 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2017두39419.md` (sha256 `df5715340afdf7fc…`).
문장 대장: `docs/gift45/ledger/2017두39419.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2017Du39419

namespace I1

/-!
## 쟁점 2017두39419-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s24] 원문: "원심이 이 사건 처분 중 2006년 귀속 증여세 부분이 적법하다고 판단한 것은 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s12] 원문: "이 사건 회사의 나머지 주식 3,000주를 원고 명의로 양수하였다" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "2006년 주식 취득은 이미 체납상태에 빠져있던 소외 1이 조세채권의 확보를 곤란하게 하고 그 납부를 회피할 의도 등에서 원고에게 명의신탁을 한 것으로 보이며" -/
  a1 : w.avoidance
  /-- [s23] 원문: "원고에게 명의신탁을 한 것으로 보이며" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NoAvoidance w := by
  have _ := hf.f2
  have _ := ha.a2
  exact not_noAvoidance_of_avoidance w (by simp [Lacks, hf.f1]) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    purposeOverall := True
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두39419-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s33] 원문: "조세회피의 목적에 관한 법리를 오해하여 필요한 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 2009년 주식 취득이 체납 조세채무의 회피와 무관하고(s28), 제2차 납세의무·간주취득세 회피 목적이 있었다고 볼 수 없으며(s29), 회피된 종합소득세도 없다(s30)고 세목별로 판단했으나, '조세회피 목적이 없었다'는 결론은 내지 않고 원심이 구체적으로 살피지 않았다는 이유(법리오해·심리미진)로 파기환송했다(s32~s33). 세목별 판단을 합쳐 ¬ w.avoidance로 받는 것은 판결문 구절보다 넓다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s14] 원문: "이 사건 회사의 주식 15,000주를 원고 명의로 취득하였다" -/
  f2 : w.asset = .share
  /-- [s26] 원문: "유상증자를 하면서, 주주인 원고 명의로 배정된 신주의 대금을 납입하여 취득한 것이다" -/
  f3 : w.origin = .paidInIncrease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "소외 1이 경영상 필요에 의하여 유상증자를 하면서 절차상의 번거로움을 피할 목적에서 종래 주식보유현황에 기초하여 원고 명의로 인수한 것" -/
  a1 : w.ownerDiffers

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    origin := .paidInIncrease
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2017Du39419
