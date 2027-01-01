import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2003-10-10 선고 2001다77888 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2003-10-10_2001다77888.md` (sha256 `7af84dd241422e0e…`).
문장 대장: `docs/mort360/ledger/2001다77888.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2001Da77888

namespace I1

/-!
## 쟁점 2001다77888-1 — 보정용

법원의 결론: 피담보채권이 확정되었다
[s12] 원문: "원심이 이 사건 근저당권의 피담보채권이 확정되어 보통의 저당권으로 되었다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: fix_dealings_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채권최고액 2억 5천만 원, 채무자 소외 1, 근저당권자 원고로 된 근저당권설정계약을 체결하고" -/
  f1 : w.kind = some .keun

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "어음할인거래약정 및 신용카드거래약정에 의한 거래가 1998. 4. 27. 및 1998. 2. 12.에는 각 종료되어" -/
  a1 : w.dealingsOver

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Fixed w := by
  exact Or.inl ⟨.dealingsEnd, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    dealingsOver := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다77888-2 — 보정용

법원의 결론: 근저당권이 소멸하지 않는다
[s12] 원문: "원심이 피담보채권의 양도로 인하여 이 사건 근저당권이 소멸한다고 볼 수 없다고 판단한 것은 수긍할 수 있으나"

이 판결이 스스로 세운 법리로 증명함: accessoriness, assign_lag
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채권 전액을 양도하였고" -/
  f1 : w.claimAssigned = some true
  /-- [s9] 원문: "근저당권이전등기는 하지 아니한 사실" -/
  f2 : w.transferRegistered = some false
  /-- [s12] 원문: "원고와 원고보조참가인 사이에 이 사건 근저당권의 양도를 배제하는 특약이 있었다고 인정할 증거가 없는" -/
  f3 : w.detachProved = some false

theorem holding (w : World) (hf : Findings w) : MortgageSurvives w := by
  exact ⟨hf.f1, Or.inr hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimAssigned := some true
    transferRegistered := some false
    detachProved := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2001다77888-3 — 보정용

법원의 결론: 채권을 양도한 근저당권 명의인은 배당받을 수 없다
[s13] 원문: "집행채무자로부터 변제를 받기 위하여 배당표에 자신에게 배당하는 것으로 배당표의 경정을 구할 수 있는 지위에 있다고 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: assignor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채권 전액을 양도하였고" -/
  f1 : w.claimAssigned = some true
  /-- [s9] 원문: "근저당권이전등기는 하지 아니한 사실" -/
  f2 : w.transferRegistered = some false
  /-- [s13] 원문: "참가인이 이 사건 저당권을 이전받지 못할 아무런 장애도 없는데도" -/
  f3 : w.transferObstacle = some false

theorem holding (w : World) (hf : Findings w) : AssignorLostShare w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimAssigned := some true
    transferRegistered := some false
    transferObstacle := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Mortgage.Cases.C2001Da77888
