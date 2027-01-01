import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2014-05-16 선고 2014두786 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-05-16_2014두786.md` (sha256 `5199a3deb9c84e59…`).
문장 대장: `docs/gift45/ledger/2014두786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2014Du786

namespace I1

/-!
## 쟁점 2014두786-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s13] 원문: "원심은 원고가 조세회피 목적 없이 소외 1에게 이 사건 주식을 명의신탁하였다고 볼 수 없다는 이유로 이 사건 처분이 적법하다고 보았는바, 이는 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나거나 조세회피 목적에 관한 법리를 오해하여 판단을 그르친 것이다"

이 판결이 스스로 세운 법리로 증명함: avoidance_incidental
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s10] 원문: "2008. 7. 18. 소외 3 회사의 전 직원인 소외 1 명의로 대상회사의 이 사건 주식을 취득한 사실" -/
  f2 : w.asset = .share
  /-- [s7] 원문: "2008. 7. 18. 소외 1 명의로 대상회사의 제3자 배정 유상증자에 다시 참여하여 신주인수대금 4,999,120,000원을 납입하고 대상회사의 주식 4,424,000주(이하 ‘이 사건 주식’이라고 한다)를 취득한 사실" -/
  f3 : w.origin = .paidInIncrease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "때문에 원고 명의로 대상회사 주식을 취득하면 2년간 처분이 제한되었던 사실, ③ 이에 원고는" -/
  a1 : w.reason = .other
  /-- [s11] 원문: "그로 인하여 경감되는 세액은 25만 원에 불과한" -/
  a2 : w.saving = .minor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) (by simp [ha.a1, ha.a2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    origin := .paidInIncrease
    reason := .other
    saving := .minor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2014Du786
