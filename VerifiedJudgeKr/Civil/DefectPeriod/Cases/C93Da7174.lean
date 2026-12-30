import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1993-06-11 선고 93다7174 (손해배상(기),물품대금)

원문: precedent-kr `민사/대법원/대법원_1993-06-11_93다7174_7181_반소.md` (sha256 `d3bc4fab90c925c5…`).
문장 대장: `docs/sale573/ledger/93다7174.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C93Da7174

namespace I1

/-!
## 쟁점 93다7174-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s14] 원문: "피고는 상인이 아니라고 할 것이고"

**미증명** (other): 순환. 이 쟁점은 매도인인 피고가 상인인지이고, 과수원 경영과 위탁판매의 사실에서 상인이 아니라는 것을 끌어내는 규칙(상법 제4조·제5조·제46조)이 없다. 법원의 결론(a1)을 전제로 받아야만 ¬ Cut w가 나오므로 증명하지 않는다. 6개월 안의 통지(f2)로도 ¬ Cut w는 나오지 않는다(발견한 즉시 통지했다는 구절이 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 위 사과에 있는 숨은 하자를 발견하고 위 법조에서 정한 6개월 이내에 피고에게 위 하자를 통지하였음을 알 수 있으므로" -/
  f2 : w.noticedIn6 = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고는 상인이 아니라고 할 것이고" -/
  a1 : ¬ w.sellerMerchant
  /-- [s11] 원문: "위 사과를 쪼개어 보지 않으면 발견하기 어려운 성질의 숨은 하자라고 판단한 데에 소론과 같은 위법이 없으므로" -/
  a2 : w.hidden = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hidden := some true
    noticedIn6 := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다7174-2 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s14] 원문: "매수인이 상인인 한 매도인이 상인인지 여부를 불문하고 위 규정이 적용되어야 한다고 볼 여지는 없으므로"

**미증명** (other): 순환. 매도인이 상인이 아니라는 전제는 같은 판결에서 다툰 점(쟁점 1)에 대한 법원의 결론이다. 그 전제를 받으면 상법 제69조가 당사자 모두 상인인 매매에만 적용된다는 규칙에서 ¬ Cut w가 나온다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고는 상인이 아니라고 할 것이고" -/
  a1 : ¬ w.sellerMerchant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.DefectPeriod.Cases.C93Da7174
