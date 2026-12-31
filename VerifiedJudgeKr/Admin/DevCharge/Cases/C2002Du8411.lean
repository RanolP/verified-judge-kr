import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2004-07-08 선고 2002두8411 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-07-08_2002두8411.md` (sha256 `9b045386fb4548e5…`).
문장 대장: `docs/devcharge5/ledger/2002두8411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2002Du8411

namespace I1

/-!
## 쟁점 2002두8411-1 — 보정용

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s9] 원문: "이러한 원심의 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 각 공구별 공사준공일을 기준으로 그 각 공구에 해당하는 택지들에 대한 개발부담금의 부과종료시점을 산정하여야 한다고 판단하였다" -/
  f1 : w.assumedEnd = some .workDone
  /-- [s8] 원문: "주택건설업자 등에게 위 택지를 분양한 후" -/
  f2 : w.buyer = some .outsiders
  /-- [s8] 원문: "위 택지를 분양한 후 첫 회 부불금을 지급받은 날 또는 건축착공신고일 이후에도 조성공사를 계속하여" -/
  f3 : w.saleEarlier = some true
  /-- [s8] 원문: "단계별 최종 준공일 이전인 각 공구별 공사준공일" -/
  f4 : w.workDoneEarlier = some true
  /-- [s8] 원문: "이 사건 개발사업을 주택건설사업자 등과 합동개발방식에 의하여 시행하면서" -/
  f5 : w.jointDevelopment = some true
  /-- [s8] 원문: "위 택지를 분양한 후 첫 회 부불금을 지급받은 날 또는 건축착공신고일 이후에도 조성공사를 계속하여" -/
  f6 : w.worksContinued = some true
  /-- [s8] 원문: "공구별 준공검사를 받을 무렵에 이르러 전기, 가스, 상하수도 등 택지로서의 사용목적에 부합하는 제반 기반시설의 공사가 완료되고" -/
  f7 : w.infraDone = some true

theorem holding (w : World) (hf : Findings w) : JointDevEnd w := by
  exact ⟨hf.f1, hf.f5, hf.f4, Or.inl hf.f3, hf.f6, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .workDone
    buyer := some .outsiders
    saleEarlier := some true
    workDoneEarlier := some true
    jointDevelopment := some true
    worksContinued := some true
    infraDone := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두8411-2 — 보정용

법원의 결론: 개발비용으로 공제한다
[s13] 원문: "이를 개발비용에 산입하여야 한다고 판단한 것은 옳고"

**미증명** (no_facts): 행정청의 요구로 부담했다는 것(demanded)과 원래 지방자치단체가 부담할 사항이라는 것(publicDuty)을 이 사건에 대해 말하는 구절이 없다. 둘은 일반 법리 문장에만 나온다. 조건에 의한 부담금이라고 본 구절은 다툰 결론 자체라서 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "추가설치를 위한 비용으로 10억 원을 지출한 사실" -/
  f1 : w.spent = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.costKind = some .levy ∧ w.demanded = some true ∧ w.publicDuty → Deductible w := by
  rintro ⟨h1, h2, h3⟩
  simp [Deductible, h1, h2, h3, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spent := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C2002Du8411
