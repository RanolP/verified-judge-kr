import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1984-06-26 선고 84마13 (공탁 공무원의 처분에 대한 이의)

원문: precedent-kr `민사/대법원/대법원_1984-06-26_84마13.md` (sha256 `fc37ee82489cbc67…`).
문장 대장: `docs/seiz246/ledger/84마13.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C84Ma13

namespace I1

/-!
## 쟁점 84마13-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s12] 원문: "이 사건과 같이 재항고인의 설시 채권에 대한 적법한 압류 및 전부명령이 있은 이상 이는 유효하다 할 것이고"

**미증명** (no_facts): 구법에서 전부명령의 효력에 필요한 채무자에 대한 송달(debtorServed)이나 확정을 말하는 구절이 없다. 판결문은 제3채무자에 대한 송달만 적었다. "적법한 압류 및 전부명령"은 법원의 결론이어서 이 요건의 출처로 쓰면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1982.12.11 제 3 채무자에게 송달되고" -/
  f1 : w.servedOn = some 19821211
  /-- [s10] 원문: "항고외 최용화가 원결정 설시의 경락허가결정에 대한 즉시항고를 함에 담보로 금140만원을 공탁하였는데 그 채권자인 재항고인이 1982.12.10 위 최용화의 공탁금회수청구 채권에 대하여" -/
  f2 : w.claim = some .conditional
  /-- [s15] 원문: "재항고인 및 위 이순분의 채권압류는 경합되어 각 전부명령은 무효의 것이고" -/
  f3 : w.objections = [.overlap]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.rectified = none
  /-- [s10] 원문: "재항고인이 1982.12.10 위 최용화의 공탁금회수청구 채권에 대하여 설시와 같은 채권압류 및 전부명령을 받아" -/
  f5 : w.order = some .transfer
  /-- [s10] 원문: "항고외 이순분이 1983.4.15 위와 같은 채권에 대한 채권압류 및 전부명령을 받아 같은 4.16 제 3채무자에 대하여 송달한 바" -/
  f6 : w.rivals = [{ kind := .attachment, whole := some true, date := some 19830416 }]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ OldProcedure w ∧ ServedThird w ∧ ClaimFit w ∧ NoOverlap w := by
  refine ⟨hf.f5, ?_, Or.inl ⟨19821211, by simp [serviceDate, hf.f4, hf.f1]⟩, Or.inr (Or.inl hf.f2), by simp [hf.f6], Or.inr (Or.inl ?_)⟩
  · simp [OldProcedure, FiledBefore, Before, hf.f1]
  intro r hr
  rw [hf.f6] at hr
  simp at hr
  subst hr
  simp [Rival.live, Rival.arrived, Rival.lapsed, serviceDate, precedes, hf.f4, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    servedOn := some 19821211
    claim := some .conditional
    objections := [.overlap]
    order := some .transfer
    rivals := [{ kind := .attachment, whole := some true, date := some 19830416 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C84Ma13
