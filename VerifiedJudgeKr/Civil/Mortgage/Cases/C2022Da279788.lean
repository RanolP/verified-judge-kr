import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2025-06-12 선고 2022다279788 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2025-06-12_2022다279788.md` (sha256 `2fdf66eb0b2fe1cc…`).
문장 대장: `docs/mort360/ledger/2022다279788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2022Da279788

namespace I1

/-!
## 쟁점 2022다279788-1 — 검증용(사후 검증)

법원의 결론: 물상대위의 대상이다
[s33] 원문: "물상대위권을 행사하여 그 대금으로부터 우선변제를 받을 수 있는 권리를 계속 보유하고 있었다"

**미증명** (vocab_gap): 등록이 직권말소된 자동차의 차체가 저당권의 실질적 대위물이라는 판단이다. Fund는 금전·청구권만 담고 차체와 자동차등록 말소를 옮길 말이 없다. 목록 밖 대상으로 두고 가치 변형물이라는 평가(otherFundCovered)를 받으면 다툰 결론 자체여서 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 각 대출채권을 담보하기 위해 2015. 11. 11. 소외 회사 소유이던 (차량번호 1 생략) 자동차에 대해 채권가액 9,800만 원의 저당권을" -/
  f1 : w.kind = some .ordinary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .ordinary }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다279788-2 — 검증용(사후 검증)

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s34] 원문: "그때에 저당권자인 원고로서는 저당권을 상실하는 손해를 입게 되었다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: vehicle_lost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 각 대출채권을 담보하기 위해 2015. 11. 11. 소외 회사 소유이던 (차량번호 1 생략) 자동차에 대해 채권가액 9,800만 원의 저당권을" -/
  f1 : w.kind = some .ordinary
  /-- [s12] 원문: "자동차에 대해 채권가액 5,860만 원의 저당권을 설정하여 각 자동차에 대한 저당권등록을 마쳤다" -/
  f2 : w.vehicleLien = some true
  /-- [s18] 원문: "이 사건 각 자동차에 관한 자동차등록이 모두 직권으로 말소되었다" -/
  f3 : w.vehicleDeregistered = some true
  /-- [s19] 원문: "소외 회사로부터 이 사건 각 자동차를 취득한 성명불상자가 이 사건 각 자동차에 대한 자동차 신규등록을 신청하였는데, 그 신청을 받은 피고 소속 공무원은 원고의 저당권 및 가압류에 관한 권리관계가 소멸되었음을 증명하는 서류 등이 제출되지 않았음에도 이 사건 각 자동차에 대한 자동차 신규등록을 모두 마쳐주었다" -/
  f4 : w.vehicleReregistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "자동차관리법이 정한 사유와 절차에 따라 적법하게 직권으로 말소되었지만" -/
  a1 : w.deregistrationLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : VehicleLienLost w := by
  exact ⟨hf.f2, hf.f3, ha.a1, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .ordinary
    vehicleLien := some true
    vehicleDeregistered := some true
    vehicleReregistered := some true
    deregistrationLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2022Da279788
