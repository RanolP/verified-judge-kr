import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1990-11-23 선고 90누4464 (부동산중개인영업소허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-11-23_90누4464.md` (sha256 `961f84e5ac098682…`).
문장 대장: `docs/broker33/ledger/90누4464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C90Nu4464

namespace I1

/-!
## 쟁점 90누4464-1 — hold-out(사후 검증)

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: no_gain_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 중개보조원인 소외 3에게" -/
  f1 : w.actor = some .employee
  /-- [s8] 원문: "소외 3에게 전매를 의뢰하였는데" -/
  f2 : w.requested = some true
  /-- [s8] 원문: "위 소외 3의 중개로 같은 해 1.30. 소외 4에게" -/
  f3 : w.dealRole = some .intermediary
  /-- [s8] 원문: "금 34,300,000원에 이 사건 부동산을 전매하고" -/
  f4 : w.salePrice = some 34300000
  /-- [s8] 원문: "금 34,300,000원에 이 사건 부동산을 전매하고" -/
  f5 : w.object = some .realEstate
  /-- [s8] 원문: "부동산중개업법 제15조 제6호 소정의" -/
  f6 : w.ground = some .prohibitedAct
  /-- [s8] 원문: "탈세를 목적으로 이전등기를 하지 아니한 부동산의 매매를 중개하여 부동산투기를 조장하는 행위" -/
  f7 : w.charge = some .speculation
  /-- [s8] 원문: "원고의 중개보조원인 소외 3에게" -/
  f8 : w.isBrokerEtc = some true
  /-- [s8] 원문: "위 소외 1이 위 인정과 같이 전매차익을 노려 계약금만 걸어 놓고 중간생략등기의 방법으로 위 부동산을 단기전매하여 각종 세금을 포탈하려는 것을 알고도 이에 동조하여 그 전매를 중개하였는데" -/
  f9 : w.evasionResale = some true
  /-- [s8] 원문: "위 소외 3의 중개로 같은 해 1.30. 소외 4에게" -/
  f10 : w.stage = some .forming

theorem holding (w : World) (hf : Findings w) : GroundMet w := by
  simp only [GroundMet, hf.f6, Violation, hf.f7]
  exact ⟨⟨hf.f8, Or.inl hf.f9, brokerageAct_of_forming w (objectOk_of w hf.f5 (by simp [Obj.Covered])) hf.f3 hf.f10⟩, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .employee
    requested := some true
    dealRole := some .intermediary
    salePrice := some 34300000
    object := some .realEstate
    ground := some .prohibitedAct
    charge := some .speculation
    isBrokerEtc := some true
    evasionResale := some true
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C90Nu4464
