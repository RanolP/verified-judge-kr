import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-08-14 선고 2022다291153 (임금[소정근로시간 단축 합의가 무효로 된 경우 종전의 간주근로시간 합의가 그대로 적용되는지 및 격일제 근로자의 유급 주휴시간 산정 방법이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2022다291153.md` (sha256 `0998e95e13a776d6…`).
문장 대장: `docs/minwage6/ledger/2022다291153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2022Da291153

namespace I1

/-!
## 쟁점 2022다291153-1 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s33] 원문: "이 사건 소정근로시간 단축 합의는 무효이나"

**미증명** (other): 순환: 단축 합의가 탈법행위로 무효인지가 이 쟁점에서 다툰 판단이고, 회피 목적 등은 그 결론을 이루는 평가다. 원심이 이어서 낸 결론인 8시간만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 일반택시운송사업을 영위하는 합명회사이고, 원고들은 피고에 고용되어 격일제 근무를 한 근로자들이다" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "2010. 7. 1.부터 피고가 소재한 진주시 지역에 시행되어" -/
  f2 : w.region = some .city
  /-- [s13] 원문: "1일 소정근로시간을 4시간, 3시간 30분, 2시간으로 순차적으로 단축하기로 합의하였다" -/
  f3 : w.shortened = some true
  /-- [s12] 원문: "합한 총 12시간으로 정하고 있었다" -/
  f4 : w.priorDayMin = some 720

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : fallbackDayMin w = some 480 := by
  rw [fallbackDayMin, hf.f4]; rfl

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    shortened := some true
    priorDayMin := some 720 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다291153-2 — 보정용

법원의 결론: 종전 간주근로시간 합의가 그대로 적용되지 않는다
[s33] 원문: "그러한 사정만으로 기준근로시간 초과 부분에 대한 이 사건 약정근로시간 합의가 그대로 적용되는 것은 아니어서 2010년 이후에는 간주근로시간 합의가 존재하지 않는다고 보아야 하므로"

이 판결이 스스로 세운 법리로 증명함: deemed_not_revived
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "소정근로시간 단축에 관하여만 합의하였을 뿐, 연장근로시간, 야간근로시간에 관하여는 약정하지 않았다" -/
  f1 : w.deemedKept = some false

theorem holding (w : World) (hf : Findings w) : DeemedEnded w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deemedKept := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022다291153-3 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s62] 원문: "위 각 수당들은 소정의 근로에 대하여 매월 1회 이상 지급하는 임금으로 비교대상 임금에 해당한다"

**미증명** (other): 순환: 월 만근일(13일) 또는 10일을 근무하면 주는 수당(s61)이 소정근로의 대가인지가 다툰 점이다. .base로 적으면 그 판단을 되풀이하고, 그런 조건부 수당을 담을 다른 Nature도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 일반택시운송사업을 영위하는 합명회사이고, 원고들은 피고에 고용되어 격일제 근무를 한 근로자들이다" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "2010. 7. 1.부터 피고가 소재한 진주시 지역에 시행되어" -/
  f2 : w.region = some .city

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2022다291153-4 — 보정용

법원의 결론: 원심이 적용한 유급 주휴시간 수가 너무 길다
[s56] 원문: "원고들의 유급 주휴시간이 8시간이라고 판단하였으니, 이러한 원심의 판단에는 유급 주휴시간의 산정 방법에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: holiday_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s51] 원문: "2009년 임금협정에 따른 1일 소정근로시간은 8시간인 사실" -/
  f1 : w.shiftMin = some 480
  /-- [s56] 원문: "원고들의 유급 주휴시간이 8시간이라고 판단하였으니" -/
  f2 : w.assertedHolidayMin = some 480

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "2009년 임금협정에서의 월 만근일은 월 단위 소정근로일로도 볼 소지가 있어, 원고들의 1주 평균 소정근로시간은 23.78시간[= {(8시간 × 13일 × 11개월) + (8시간 × 12일 × 1개월)} ÷ 365일 × 7일]이다." -/
  a1 : w.yearShifts = some 155

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HolidayTimeWrong w := by
  exact ⟨480, 155, 480, hf.f1, ha.a1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shiftMin := some 480
    yearShifts := some 155
    assertedHolidayMin := some 480 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2022Da291153
