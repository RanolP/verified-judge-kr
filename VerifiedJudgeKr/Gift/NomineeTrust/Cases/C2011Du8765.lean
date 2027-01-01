import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2011-09-29 선고 2011두8765 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-29_2011두8765.md` (sha256 `8087c6faaaa09223…`).
원심: 부산고등법원 2011-04-06 선고 2009누7233, precedent-kr `세무/하급심/부산고등법원_2011-04-06_2009누7233.md` (sha256 `9e8309195d97130e…`).
문장 대장: `docs/gift45/ledger/2011두8765.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2011Du8765

namespace I1

/-!
## 쟁점 2011두8765-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 원고들 이름으로 주주명부에 명의개서(등기등)를 했다는 구절이 판결문에 없어('명의신탁받은 것'이라고만 했다) Recorded w와 Deemed w를 끌어낼 수 없다. 조세회피 목적은 '없다는 점을 인정할 증거가 없다'고 했다. 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s10] 원문: "원고들이 각각 취득한 원심판결 기재 주식회사 유디시파크의 주식" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외인으로부터 명의신탁받은 것이고" -/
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
    lawBefore := some 8828
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두8765-2 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s17] 원문: "구 상증법 제31조 제4항에 의하여 증여세를 부과할 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: return_within_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s15] 원문: "유시디파크 주식 12,000주" -/
  f2 : w.asset = .share
  /-- [s15] 원문: "같은 달 31일 원고 4로 명의수탁자를 변경하는 한편" -/
  f3 : w.returnKind = .assetToThirdParty
  /-- [s15] 원문: "소외인은 2007. 1. 12. 원고 5에게 유시디파크 주식 12,000주를 명의신탁하였다가" -/
  f4 : w.trustDate = some 20070112
  /-- [s15] 원문: "소외인은 2007. 1. 12. 원고 5에게 유시디파크 주식 12,000주를 명의신탁하였다가 같은 달 31일 원고 4로 명의수탁자를 변경하는 한편" -/
  f5 : w.returnDate = some 20070131
  /-- [원심 부산고등법원 2011-04-06 선고 2009누7233 · a53] 원문: "피고 진주세무서장은 2008. 1. 11."
  상급심에서 파기·배척되지 않음: 원고 5에 대한 부과처분일(a52-a54)로 다툼 없는 처분 경위(a57). 파기 사유는 상증법 제31조 제4항의 적용 법리(s18)이고 처분일은 다투어지지 않음 -/
  f6 : w.assessedBeforeReturn = false

theorem holding (w : World) (hf : Findings w) : Returned w := by
  exact ⟨by simp [Has, hf.f1], Or.inr hf.f3, hf.f6, 20070112, 20070131, Or.inr hf.f4, hf.f5, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    returnKind := .assetToThirdParty
    returnDate := some 20070131
    assessedBeforeReturn := false
    trustDate := some 20070112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2011Du8765
