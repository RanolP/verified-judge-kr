import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2017-12-28 선고 2017다2359 (임금)

원문: precedent-kr `민사/대법원/대법원_2017-12-28_2017다2359.md` (sha256 `785e724270408da6…`).
문장 대장: `docs/minwage6/ledger/2017다2359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017Da2359

namespace I1

/-!
## 쟁점 2017다2359-1 — 검증용(사후 검증)

법원의 결론: 차액 청구를 막는 약정으로서 효력이 없다
[s22] 원문: "삼진택시 노동조합이 이 사건 변경협약만으로 그에 관한 원고의 권리를 포기하는 처분행위를 할 수는 없다"

**미증명** (other): 순환: 변경협약이 이미 생긴 차액 청구권의 포기에 해당한다는 것을 말하는 구절이 결론 문장(s22)뿐이다. 인정사실(s15, s16)은 협약의 체결일·근로시간·유효기간만 적고 지난 기간의 차액을 없애는 조항을 적지 않았다(2016다32193의 s18과 다르다). w.waiver = some .unionWaivesAccrued를 s22에서 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소속 택시운전근로자로 하여금 1일 총 운송수입금 중 일정액을 피고에게 납부하게 하고 이를 제외한 나머지 운송수입금" -/
  f1 : w.fixedQuota = some true
  /-- [s10] 원문: "경주시에서 일반택시운송사업을 하면서" -/
  f2 : w.region = some .city
  /-- [s10] 원문: "소속 택시운전근로자로 하여금" -/
  f3 : w.taxi = some true
  /-- [s17] 원문: "원고는 2010. 7. 22. 입사하여 피고 소속 택시운전근로자로 근무하였고" -/
  f4 : w.workFrom = some 20100722

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TaxiRule w ∧ w.fixedQuota = some true := by
  exact ⟨⟨hf.f3, _, _, hf.f2, hf.f4, by decide⟩, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .city
    taxi := some true
    workFrom := some 20100722 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다2359-2 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s23] 원문: "원고의 청구를 신의성실의 원칙에 반하는 권리행사로 보기 어렵다"

**미증명** (other): 순환: 신의칙 위반인지가 다툰 점이고, 법원은 신의 공여가 없었다는 등 여러 사정을 종합해 평가했다. 그 평가를 전제로 받으면 결론을 되풀이한다. 규칙에도 신의칙의 어휘와 목표(claimAllowed)가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소속 택시운전근로자로 하여금 1일 총 운송수입금 중 일정액을 피고에게 납부하게 하고 이를 제외한 나머지 운송수입금" -/
  f1 : w.fixedQuota = some true
  /-- [s10] 원문: "경주시에서 일반택시운송사업을 하면서" -/
  f2 : w.region = some .city
  /-- [s10] 원문: "소속 택시운전근로자로 하여금" -/
  f3 : w.taxi = some true
  /-- [s11] 원문: "소정근로시간은 1일 7시간 20분" -/
  f4 : w.priorDayMin = some 440
  /-- [s16] 원문: "소정근로시간은 기존보다 단축된 1일 3시간 20분" -/
  f5 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .city
    taxi := some true
    priorDayMin := some 440
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2017Da2359
