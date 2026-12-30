import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2004-08-16 선고 2003다9636 (주주총회결의등무효확인)

원문: precedent-kr `민사/대법원/대법원_2004-08-16_2003다9636.md` (sha256 `0588bdef19b636ec…`).
문장 대장: `docs/corpnull429/ledger/2003다9636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2003Da9636

namespace I1

/-!
## 쟁점 2003다9636-1 — 보정용

법원의 결론: 무효의 소가 아닌 방법으로 다툴 수 없다
[s12] 원문: "직접 전환사채발행무효의 소에 의하지 않고 그 발행 과정의 하나인 이사회결의의 무효 확인을 구하는 청구의 소는 부적법하다고 판단하였는바"

**미증명** (no_facts): 발행의 전제인 결의 등에 흠이 극히 중대하여 발행이 존재하지 않는 정도인지(graveDefect)는 원고가 부존재를 주장해 다툰 점이거나 판결문이 따로 말하지 않은 점이라 전제로 받지 않았다. 인수·납입·등기로 발행의 실체가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 전환사채 3억 원에 대하여 인수 청약을 하고" -/
  f1 : w.act = some .bond
  /-- [s12] 원문: "이사회결의의 무효 확인을 구하는 청구의 소" -/
  f2 : w.form = some .indirect
  /-- [s12] 원문: "대여금 3억 원으로 납입에 갈음하는 것으로 합의한 후 이를 인수하였고" -/
  f3 : w.subscribed = some true
  /-- [s12] 원문: "대여금 3억 원으로 납입에 갈음하는 것으로 합의한 후 이를 인수하였고" -/
  f4 : w.paid = some true
  /-- [s12] 원문: "위와 같은 전환사채에 관하여 등기까지 마친 사실" -/
  f5 : w.registered = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ w.form = some .indirect ∧ HasSubstance w := by
  exact ⟨Or.inr (Or.inl hf.f1), hf.f2, hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .indirect
    subscribed := some true
    paid := some true
    registered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다9636-2 — 보정용

법원의 결론: 제소기간이 지났다
[s15] 원문: "6월의 제소기간이 경과된 후에 제기되었다는 이유로 부적법하다 하여 각하하였는바, 위와 같은 원심의 판단은 위 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 순환: 판결문은 발행일부터 6월의 제소기간이 경과한 후에 소를 냈다는 결론만 적고, 소를 낸 날도 발행한 날도 적지 않았다. 등기한 날(1999. 5. 17.)은 있으나 발행일이라고 적혀 있지 않다. 기간이 지났다는 결론을 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "전환사채발행무효 확인의 소" -/
  f1 : w.act = some .bond
  /-- [s15] 원문: "전환사채발행무효 확인의 소" -/
  f2 : w.form = some .nullity

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ w.form = some .nullity := by
  exact ⟨Or.inr (Or.inl hf.f1), hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .nullity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003다9636-3 — 보정용

법원의 결론: 제소기간을 지켰다
[s16] 원문: "전환사채발행부존재 확인의 소에 있어서는 상법 제429조 소정의 6월의 제소기간의 제한이 적용되지 아니함은 위에서 본 바와 같으므로 이 부분 원심 판단은 잘못이라 할 것이나"

이 판결이 스스로 세운 법리로 증명함: bond_analogy, nonexistence_no_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 전환사채발행부존재 확인의 소에 대하여도" -/
  f1 : w.act = some .bond
  /-- [s16] 원문: "이 사건 전환사채발행부존재 확인의 소에 대하여도" -/
  f2 : w.form = some .nonexistence

theorem holding (w : World) (hf : Findings w) : Timely w := by
  exact Or.inr ⟨hf.f2, Or.inr (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .nonexistence }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003다9636-4 — 보정용

법원의 결론: 발행의 실체가 있어 부존재가 아니다
[s16] 원문: "이 사건 전환사채 발행의 실체는 존재한다고 보아야 할 것이고"

**미증명** (no_facts): 순환: 발행의 전제인 결의 등에 흠이 극히 중대하여 발행이 존재하지 않는 정도인지(graveDefect)는 원고가 부존재를 주장해 다툰 점이거나 판결문이 따로 말하지 않은 점이라 전제로 받지 않았다. 인수·납입·등기로 발행의 실체가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 전환사채 3억 원에 대하여 인수 청약을 하고" -/
  f1 : w.act = some .bond
  /-- [s16] 원문: "이 사건 전환사채발행부존재 확인의 소에 대하여도" -/
  f2 : w.form = some .nonexistence
  /-- [s12] 원문: "대여금 3억 원으로 납입에 갈음하는 것으로 합의한 후 이를 인수하였고" -/
  f3 : w.subscribed = some true
  /-- [s12] 원문: "대여금 3억 원으로 납입에 갈음하는 것으로 합의한 후 이를 인수하였고" -/
  f4 : w.paid = some true
  /-- [s12] 원문: "위와 같은 전환사채에 관하여 등기까지 마친 사실" -/
  f5 : w.registered = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ w.form = some .nonexistence ∧ HasSubstance w := by
  exact ⟨Or.inr (Or.inl hf.f1), hf.f2, hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .nonexistence
    subscribed := some true
    paid := some true
    registered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.CorpNullity.Cases.C2003Da9636
