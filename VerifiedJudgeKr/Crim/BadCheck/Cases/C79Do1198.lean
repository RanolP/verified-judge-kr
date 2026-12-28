import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1980-02-26 선고 79도1198 (부정수표단속법위반·사기·상법위반)

원문: precedent-kr `형사/대법원/대법원_1980-02-26_79도1198.md` (sha256 `6c78d54fcf884f63…`).
문장 대장: `docs/badcheck2/ledger/79도1198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C79Do1198

namespace I1

/-!
## 쟁점 79도1198-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s13] 원문: "피고인은 본건 수표를 발행할 때에 수표 부도에 관한 고의가 있었다고 할 것인 바"

**미증명** (other): 순환: 부도에 관한 고의가 다툰 점인데, 고의가 있었다는 것은 이 법원의 결론 구절로만 받을 수 있다. 예금과 확보책이 없었다는 사정에서 예견을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s8] 원문: "한림내화공업 주식회사 대표이사 피고인 명의로 당좌계정을 설정하고 수표거래를 하여 오다가" -/
  f2 : w.role = some .corpSigner
  /-- [s8] 원문: "선일자수표를 발행 교부하고" -/
  f3 : w.act = some .delivered
  /-- [s8] 원문: "동년 9.7 공소외 황의민에게" -/
  f4 : w.actDate = some 19730907
  /-- [s8] 원문: "발행일자를 1974.5.31로한" -/
  f5 : w.faceDate = some (.on 19740531)
  /-- [s8] 원문: "수표소지인이 1974.2.19 위 은행에 지급제시 하였으나" -/
  f6 : w.presentDate = some 19740219
  /-- [s8] 원문: "무거래로 지급되지 아니하게 한 사실" -/
  f7 : w.refusal = some .suspended
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.filledOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.amountBlank = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : UnpaidCheck w ∧ RefusedForListedCause w := by
  refine ⟨⟨Or.inl ⟨_, hf.f2, by simp⟩, hf.f3, ?_, by simp [FillExpired, hf.f8], by simp [OverAuthority, hf.f9]⟩, Or.inr (Or.inl hf.f7)⟩
  simp [PresentedInTime, hf.f5, hf.f6, dayNum]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    act := some .delivered
    actDate := some 19730907
    faceDate := some (.on 19740531)
    presentDate := some 19740219
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 79도1198-2 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s13] 원문: "발행일자 도래 전에 특약에 반하여 지급제시 하였다거나 수표 발행경위 및 지급 못하게 된 경위 등에 참작할 대내적 사유가 있다는 사정만으로 부정수표 발행의 죄책을 면할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s8] 원문: "한림내화공업 주식회사 대표이사 피고인 명의로 당좌계정을 설정하고 수표거래를 하여 오다가" -/
  f2 : w.role = some .corpSigner
  /-- [s8] 원문: "선일자수표를 발행 교부하고" -/
  f3 : w.act = some .delivered
  /-- [s8] 원문: "동년 9.7 공소외 황의민에게" -/
  f4 : w.actDate = some 19730907
  /-- [s8] 원문: "발행일자를 1974.5.31로한" -/
  f5 : w.faceDate = some (.on 19740531)
  /-- [s8] 원문: "수표소지인이 1974.2.19 위 은행에 지급제시 하였으나" -/
  f6 : w.presentDate = some 19740219
  /-- [s8] 원문: "무거래로 지급되지 아니하게 한 사실" -/
  f7 : w.refusal = some .suspended
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.filledOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.amountBlank = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.trustedNoPresent = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인은 본건 수표를 발행할 때에 수표 부도에 관한 고의가 있었다" -/
  a1 : w.foresaw

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Offense w := by
  simp only [Offense, hf.f1]
  refine ⟨by simp [InForce, ActSince, hf.f1, hf.f4], ⟨Or.inl ⟨_, hf.f2, by simp⟩, hf.f3, ?_, by simp [FillExpired, hf.f8], by simp [OverAuthority, hf.f9]⟩, Or.inr (Or.inl hf.f7), ⟨ha.a1, by simp [TrustExcuse, hf.f10]⟩, by simp [CorpExcused, hf.f2]⟩
  simp [PresentedInTime, hf.f5, hf.f6, dayNum]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    act := some .delivered
    actDate := some 19730907
    faceDate := some (.on 19740531)
    presentDate := some 19740219
    refusal := some .suspended
    foresaw := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C79Do1198
