import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2002-09-04 선고 2000다54406 (소유권말소등기등·손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2002-09-04_2000다54406_54413.md` (sha256 `59dd300af8e6c545…`).
문장 대장: `docs/broker33/ledger/2000다54406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2000Da54406

namespace I1

/-!
## 쟁점 2000다54406-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s15] 원문: "위 피고들에 대한 부동산중개업법 제19조의 규정에 기한 손해배상의 청구도 배척한 것이라고 할 것이니, 거기에 판단유탈의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 순환: 책임을 부정한 이유는 중개에 고의·과실이 없다는 판단뿐인데 그것이 쟁점의 결론이다. 의무 위반이 없음을 끌어낼 원자 사실이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "교환 대상인 판시 금곡리 임야" -/
  f1 : w.object = some .land
  /-- [s15] 원문: "이 사건 교환계약을 중개함에 있어서 고의 또는 과실이 없다" -/
  f2 : w.dealRole = some .intermediary
  /-- [s15] 원문: "이 사건 교환계약을 중개함에 있어서" -/
  f3 : w.stage = some .forming

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다54406-2 — 보정용

법원의 결론: 보수 약정의 전부 또는 한도를 넘는 부분이 무효다
[s17] 원문: "이른바 강행법규에 속하는 것으로서 그 한도액을 초과하는 부분은 무효라고 보아야 할 것이다"

**미증명** (no_facts): 지급한 수수료의 금액과 한도액이 판결문에 없다. 법원도 실제로 지급한 금액과 반환의무자에 관하여 심리가 더 필요하다고 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "교환 대상인 판시 금곡리 임야" -/
  f1 : w.object = some .land
  /-- [s15] 원문: "이 사건 교환계약을 중개함에 있어서 고의 또는 과실이 없다" -/
  f2 : w.dealRole = some .intermediary
  /-- [s15] 원문: "이 사건 교환계약을 중개함에 있어서" -/
  f3 : w.stage = some .forming

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ LiabilityAct w := by
  have h : ObjectOk w := objectOk_of w hf.f1 (by simp [Obj.Covered])
  exact ⟨h, Or.inl (brokerageAct_of_forming w h hf.f2 hf.f3)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2000Da54406
