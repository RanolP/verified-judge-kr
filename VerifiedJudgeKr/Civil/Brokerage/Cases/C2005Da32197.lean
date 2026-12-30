import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2005-10-07 선고 2005다32197 (공제금청구등)

원문: precedent-kr `민사/대법원/대법원_2005-10-07_2005다32197.md` (sha256 `2131e6a3fe92ce79…`).
문장 대장: `docs/broker33/ledger/2005다32197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da32197

namespace I1

/-!
## 쟁점 2005다32197-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s14] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"

**미증명** (vocab_gap): 순환: 잔금을 받아 횡령한 행위가 중개행위인지가 바로 쟁점인데, 규칙은 sociallyBrokerage나 followThroughPlanned 판단을 받아야만 이행 단계의 행위를 중개행위로 본다. 계약금·중도금 지급에도 관여한 사실은 있으나 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2004. 2. 6. 피고와 사이에" -/
  f1 : w.defendant = some .association
  /-- [s8] 원문: "공제기간인 2004. 2. 6.부터 2005. 2. 5.까지 사이에 공제가입자인 제1심 공동피고 소외 1이" -/
  f2 : w.poolCovered = some true
  /-- [s8] 원문: "제1심 공동피고 소외 1은 천안시 (주소 1 생략)에 있는 ‘○○공인중개사사무소’를 운영하는 자" -/
  f3 : w.actor = some .broker
  /-- [s8] 원문: "제1심 공동피고 소외 1의 중개 아래 소외 2로부터 위 부동산 중 492.6㎡(149평, 이하 ‘이 사건 부동산’이라 한다)를" -/
  f4 : w.dealRole = some .intermediary
  /-- [s8] 원문: "소외 4 소유의 천안시 (주소 2 생략) 전 2,463㎡" -/
  f5 : w.object = some .land
  /-- [s13] 원문: "잔금의 지급 과정에서 원고로부터 위 3,000만 원을 지급받았음에도" -/
  f6 : w.stage = some .performance
  /-- [s13] 원문: "이를 매도인에게 지급하여 주지 않고 도피하여 이를 횡령함으로써" -/
  f7 : w.misappropriated = some true
  /-- [s8] 원문: "원고는 2004. 3. 15. 제1심 공동피고 소외 1의 중개 아래 소외 2로부터 위 부동산 중 492.6㎡(149평, 이하 ‘이 사건 부동산’이라 한다)를 계약금 4,000만 원" -/
  f8 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고는 위 3,000만 원 상당의 손해를 입게 되었다" -/
  a1 : w.damage
  /-- [s13] 원문: "이를 횡령함으로써 원고는 위 3,000만 원 상당의 손해를 입게 되었다" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .association ∧ w.poolCovered = some true ∧ Attributed w ∧ ObjectOk w ∧ w.dealRole = some .intermediary ∧ Fault w ∧ w.victim = some .party ∧ w.damage ∧ w.causation := by
  exact ⟨hf.f1, hf.f2, Or.inl hf.f3, objectOk_of w hf.f5 (by simp [Obj.Covered]), hf.f4, Or.inl hf.f7, hf.f8, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    poolCovered := some true
    actor := some .broker
    dealRole := some .intermediary
    object := some .land
    stage := some .performance
    misappropriated := some true
    victim := some .party
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005다32197-2 — 보정용

법원의 결론: 과실상계를 하지 않는다
[s17] 원문: "피해자인 원고의 과실을 들어 과실상계를 하는 것은 허용되지 아니한다"

**미증명** (no_facts): 중개업자의 고의는 인정되었지만 그것이 피해자의 부주의를 이용한 것이라는 구절이 없다. 법리(고의로 "피해자의 부주의를 이용한" 사람은 과실상계를 주장하지 못한다)의 그 요건을 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고에 대하여 이 사건 공제계약에 따른 공제금의 지급을 구하는 이 사건" -/
  f1 : w.defendant = some .association
  /-- [s8] 원문: "제1심 공동피고 소외 1은 천안시 (주소 1 생략)에 있는 ‘○○공인중개사사무소’를 운영하는 자" -/
  f2 : w.actor = some .broker
  /-- [s13] 원문: "이를 매도인에게 지급하여 주지 않고 도피하여 이를 횡령함으로써" -/
  f3 : w.memberIsCulprit = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exploitedCarelessness → ¬ Offset w := by
  exact fun he => not_offset_of_member w hf.f1 hf.f3 he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    actor := some .broker
    memberIsCulprit := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2005Da32197
