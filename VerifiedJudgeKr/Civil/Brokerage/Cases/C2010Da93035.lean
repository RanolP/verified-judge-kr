import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-08-17 선고 2010다93035 (공제금)

원문: precedent-kr `민사/대법원/대법원_2012-08-17_2010다93035.md` (sha256 `6ed0bcc02bfe84be…`).
문장 대장: `docs/broker33/ledger/2010다93035.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da93035

namespace I1

/-!
## 쟁점 2010다93035-1 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s14] 원문: "이미 공제사고의 발생 여부가 객관적으로 확정되어 있어서 이 사건 공제계약이 무효가 된다고 볼 수는 없다"

**미증명** (vocab_gap): 순환: 공제계약 당시 사고 발생 여부가 확정되어 있었는지(accidentSettled)가 바로 다투어진 점이다. 공제계약일(2007. 5. 2.경)이 편취(2007. 8. 21.)보다 앞선다는 사실은 있으나 공제계약일을 적을 필드가 없고, 장래 사고를 일으킬 의도만으로는 확정이 아니라는 법리를 사실에서 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2007. 8. 21. 원고들과 ○○○빌리지 3층 301호에 관하여 이 사건 전세계약을 체결하고" -/
  f1 : w.actDate = some 20070821
  /-- [s13] 원문: "전세보증금을 지급받아 이를 편취한 사실" -/
  f2 : w.misappropriated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20070821
    misappropriated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다93035-2 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s15] 원문: "이 사건 공제약관 제17조에 의하여 무효를 주장하여 대항할 수는 없다"

**미증명** (no_facts): 원고들이 공제계약을 신뢰하여 전세계약을 체결했다는 판단은 있으나, 중개업자의 기망을 알았거나 알 수 있었던 경우가 아니라는 구절이 없다(partyKnewFraud). 약관에 의한 무효 주장에도 같은 법리가 적용된다는 점은 규칙의 어휘(poolRescinded)에 직접 나타나지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2007. 8. 21. 원고들과 ○○○빌리지 3층 301호에 관하여 이 사건 전세계약을 체결하고" -/
  f1 : w.actDate = some 20070821
  /-- [s13] 원문: "전세보증금을 지급받아 이를 편취한 사실" -/
  f2 : w.misappropriated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20070821
    misappropriated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010다93035-3 — 보정용

법원의 결론: 과실상계를 하지 않는다
[s28] 원문: "피고의 과실상계 주장을 배척한 원심의 조치는 정당하고"

**미증명** (no_facts): 중개업자의 고의는 인정되었지만 그것이 피해자의 부주의를 이용한 것이라는 구절이 없다. 법리(고의로 "피해자의 부주의를 이용한" 사람은 과실상계를 주장하지 못한다)의 그 요건을 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2007. 8. 21. 원고들과 ○○○빌리지 3층 301호에 관하여 이 사건 전세계약을 체결하고" -/
  f1 : w.actDate = some 20070821
  /-- [s13] 원문: "전세보증금을 지급받아 이를 편취한 사실" -/
  f2 : w.misappropriated = some true
  /-- [s28] 원문: "피고에게 이 사건 공제계약에 따른 공제금을 구하는 이 사건" -/
  f3 : w.defendant = some .association
  /-- [s28] 원문: "소외 1의 고의의 불법행위를 원인으로 하여" -/
  f4 : w.memberIsCulprit = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exploitedCarelessness → ¬ Offset w := by
  exact fun he => not_offset_of_member w hf.f3 hf.f4 he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20070821
    misappropriated := some true
    defendant := some .association
    memberIsCulprit := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2010Da93035
