import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2015-10-29 선고 2014다75462 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2015-10-29_2014다75462.md` (sha256 `815063b46755bb0c…`).
문장 대장: `docs/rent21/ledger/2014다75462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2014Da75462

namespace I1

/-!
## 쟁점 2014다75462-1 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s18] 원문: "구 임대주택법 제21조 제1항 제1호, 제4호에 따른 우선 분양전환 대상자가 될 수 없다고 판단한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: owner_household
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "그 배우자가 분양전환 당시까지 주택을 소유하고 있었으므로" -/
  f1 : w.ownedAtConv = some true
  /-- [s18] 원문: "구 임대주택법 제21조 제1항 제1호, 제4호에 따른" -/
  f2 : w.basis = some (.cited .act2008)

theorem holding (w : World) (hf : Findings w) : ¬ HomelessTrack w := by
  exact not_track_of_owned w (L := .act2008) (by simp [Governs, basisLaw, hf.f2]) (by decide) hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownedAtConv := some true
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다75462-2 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s17] 원문: "선착순의 방법으로 입주자로 선정된 임차인에 해당한다고 볼 증거가 없다는 등의 이유로 위 원고들의 청구를 배척한 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 다툰 점이 바로 선착순의 방법으로 선정됐는지여서 route를 전제로 받으면 순환이다. 법원은 '볼 증거가 없다'고만 했고(증명책임) 이 원고들이 실제로 어떤 경로로 들어왔는지, 주택을 소유했는지를 적지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2014다75462-3 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s20] 원문: "원고 5가 우선 분양전환 대상자에 해당하지 아니한다고 본 원심판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툰 점은 멸실시킨 주택이 구 주택공급규칙 제6조 제3항 제7호(소유하지 않은 것으로 보는 경우)에 해당하는지인데 규칙에 그 예외가 없다. 또 원고 5가 선착순 입주자가 아니라는 것은 다툰 점(75462-2)이어서 전제로 받으면 순환이라 제4호 경로를 닫지 못한다. 입주 당시 소유 사실로 제1호·제2호에 들지 않음만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고 5가 입주 시부터 다른 주택을 소유하다가" -/
  f1 : w.ownedAtStart = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.vacatedExcused → ¬ Continuous w ∧ ¬ Disposed w := by
  intro e
  constructor
  · intro h
    rcases h.2.1 with k | ⟨-, k⟩
    · simp [hf.f1] at k
    · exact e k
  · intro h
    have := h.2.1
    simp [hf.f1] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownedAtStart := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.RentalConversion.Cases.C2014Da75462
