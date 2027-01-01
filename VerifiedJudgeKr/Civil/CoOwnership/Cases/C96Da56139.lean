import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1997-03-28 선고 96다56139 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1997-03-28_96다56139.md` (sha256 `a3fdeb90b8862d7a…`).
문장 대장: `docs/coown265/ledger/96다56139.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C96Da56139

namespace I1

/-!
## 쟁점 96다56139-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s9] 원문: "구분소유적 공유관계라 할 것이어서, 원고가 특정하여 소유하고 있는 위 (다) 부분 중 판시 지분에 관한 피고 명의의 소유권이전등기는 명의신탁등기라고 판단하였는바, 기록에 비추어 보면 원심의 이러한 인정과 판단은 옳다고 여겨지고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지의 판시 각 지분을 소유한 공유자들인데" -/
  f1 : w.isLand = some true
  /-- [s9] 원문: "피고의 소유로 각 분할하기로 약정하고" -/
  f2 : w.dividedByAgreement = some true
  /-- [s9] 원문: "그 때부터 자신의 소유로 분할된 각 부분을 특정하여 점유·사용하여 온 사실" -/
  f3 : w.dividedUse = some true
  /-- [s9] 원문: "아직 이 사건 토지의 공유물분할의 절차가 완료되지 아니하여 원고는 1983. 1. 20. 이 사건 토지 중 위 소외 1의 판시 지분에 관하여 원고 앞으로 소유권이전등기를 마친 사실" -/
  f4 : w.shareRegOnly = some true
  /-- [s9] 원문: "소외 1은 위 (다) 부분을 특정하여 소외 5에게, 위 소외 5는 다시 원고에게 매도하였고" -/
  f5 : w.heldSpecificPart = some true
  /-- [s9] 원문: "피고는 이 사건 토지의 판시 각 지분을 소유한 공유자들인데" -/
  f6 : w.party = some .coOwner
  /-- [s9] 원문: "위 (다) 부분에 대한 점유도 순차 원고에게 이전하였으나" -/
  f7 : w.disputedUsedBy = some .claimant

theorem holding (w : World) (hf : Findings w) : ShareRegTrust w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4⟩, hf.f5, hf.f6, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isLand := some true
    dividedByAgreement := some true
    dividedUse := some true
    shareRegOnly := some true
    heldSpecificPart := some true
    party := some .coOwner
    disputedUsedBy := some .claimant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C96Da56139
