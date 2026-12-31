import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-09-13 선고 2010다92407 (공제금)

원문: precedent-kr `민사/대법원/대법원_2012-09-13_2010다92407.md` (sha256 `67039e7b2a3e7beb…`).
원심: 서울고등법원 2010-10-20 선고 2010나44837, precedent-kr `민사/하급심/서울고등법원_2010-10-20_2010나44837.md` (sha256 `d8369e0666106cff…`).
문장 대장: `docs/broker33/ledger/2010다92407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da92407

namespace I1

/-!
## 쟁점 2010다92407-1 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s16] 원문: "이 사건 공제계약이 무효가 된다고 볼 수는 없다"

**미증명** (vocab_gap): 순환: 공제계약 갱신 당시 공제사고의 발생 여부가 확정되어 있었는지가 다투어진 점이고, 이를 값으로 받는 것(accidentSettled)은 법원의 결론을 받는 것이 된다. 장래 사고를 일으킬 의도가 있었을 뿐이라는 사정이나 갱신일과 사고일의 앞뒤에서 이를 끌어내는 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고가 거래당사자에게 발생한 재산상 손해를 공제가입금액의 한도 내에서 보상하여 주기로 하는 내용의 이 사건 공제계약을 체결하고" -/
  f1 : w.defendant = some .association
  /-- [s15] 원문: "원고들로부터 각 전세보증금을 지급받아 이를 편취한 사실" -/
  f2 : w.misappropriated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    misappropriated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다92407-2 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s17] 원문: "이 사건 공제약관 제17조에 의하여 무효를 주장하여 대항할 수는 없다"

**미증명** (no_facts): 원고들이 공제계약의 담보적 기능을 신뢰해 새로운 이해관계를 가졌다고만 했고, 기망을 알았거나 알 수 있었는지를 직접 말한 구절이 없다. 협회가 취소가 아니라 약관에 의한 무효를 주장한 경우도 규칙의 어휘(poolRescinded)에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고가 거래당사자에게 발생한 재산상 손해를 공제가입금액의 한도 내에서 보상하여 주기로 하는 내용의 이 사건 공제계약을 체결하고" -/
  f1 : w.defendant = some .association
  /-- [s15] 원문: "원고들과 2004. 4. 3.부터 2007. 9. 3.까지 이 사건 각 전세계약을 체결하고" -/
  f2 : w.victim = some .party

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010다92407-3 — 보정용

법원의 결론: 과실상계를 하지 않는다
[s30] 원문: "피고의 과실상계 주장을 배척한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: offset_pool
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "피고에게 이 사건 공제계약에 따른 공제금을 구하는 이 사건" -/
  f1 : w.defendant = some .association
  /-- [s15] 원문: "원고들로부터 각 전세보증금을 지급받아 이를 편취한 사실" -/
  f2 : w.misappropriated = some true
  /-- [s30] 원문: "소외 1의 고의의 불법행위를 원인으로 하여" -/
  f3 : w.memberIsCulprit = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2010-10-20 선고 2010나44837 · a169] 원문: "원고들의 부주의를 이용하여 고의로 사기범행을 저질렀다고 보이므로"
  상급심이 수긍함: [s30] "피고의 과실상계 주장을 배척한 원심의 조치는 정당하고" -/
  a1 : w.exploitedCarelessness

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offset w := by
  exact not_offset_of_member w hf.f1 hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    misappropriated := some true
    memberIsCulprit := some true
    exploitedCarelessness := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2010Da92407
