import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-09-27 선고 2010다101776 (공제금)

원문: precedent-kr `민사/대법원/대법원_2012-09-27_2010다101776.md` (sha256 `d19efc1bf9675018…`).
문장 대장: `docs/broker33/ledger/2010다101776.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da101776

namespace I1

/-!
## 쟁점 2010다101776-1 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s18] 원문: "이 사건 공제계약이 이 사건 공제약관 제17조에 의하여 무효가 되었다는 피고의 주장을 배척한 원심의 결론에, 상고이유에서 주장하는 바와 같이 계약무효에 관한 법리를 오해하는 등으로 판결 결과에 영향을 미친 위법이 없다"

**미증명** (no_facts): 순환: 공제계약 당시 사고의 발생 여부가 확정되어 있지 않았다는 것은 다투어진 결론으로만 나온다. 원고가 기망을 알았거나 알 수 있었는지(partyKnewFraud)를 말하는 인정사실도 없고, 공제계약을 신뢰했다는 구절만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고는 이 사건 공제계약의 채권담보적 기능을 신뢰하여 이 사건 전세계약을 체결함으로써" -/
  f1 : w.victim = some .party

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다101776-2 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s35] 원문: "그 무렵부터 비로소 원고의 공제금청구권의 소멸시효가 진행한다는 취지로 본 원심의 판단에, 상고이유로 주장하는 바와 같이 소멸시효에 관한 법리를 오해한 위법이 없다"

**미증명** (no_facts): 시효의 기산점이 "2008. 무렵"으로만 적혀 날짜로 옮길 수 없고, 공제사고가 발생한 날과 공제금을 청구한 날을 말하는 구절이 없다. 기산점 자체도 다투어진 점이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고에게 이 사건 공제계약에 따른 공제금을 구하는 이 사건" -/
  f1 : w.defendant = some .association

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010다101776-3 — 보정용

법원의 결론: 과실상계를 하지 않는다
[s38] 원문: "피고의 과실상계 주장을 배척한 원심의 조치에 상고이유에서 주장하는 바와 같이 과실상계에 관한 법리를 오해한 위법이 없다"

**미증명** (rule_gap): 법원은 고의로 불법행위를 한 중개업자가 과실상계를 주장할 수 없다는 법리를 그 책임을 보증하는 협회에 대한 공제금 청구에도 적용했다. 규칙(Offset)은 책임이 문제 된 사람 자신이 가담했는지만 보므로 협회의 경우를 담지 않는다. 협회를 가담하지 않은 사람으로 보면 원고의 과실이 있을 때 규칙은 반대로 과실상계를 인정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고에게 이 사건 공제계약에 따른 공제금을 구하는 이 사건" -/
  f1 : w.defendant = some .association
  /-- [s38] 원문: "소외 1의 고의의 불법행위를 원인으로 하여" -/
  f2 : w.misappropriated = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    misappropriated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2010Da101776
