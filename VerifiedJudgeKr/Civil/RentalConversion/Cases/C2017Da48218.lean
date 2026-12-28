import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2021-09-09 선고 2017다48218 (소유권이전청구권가등기말소등기)

원문: precedent-kr `민사/대법원/대법원_2021-09-09_2017다48218.md` (sha256 `64c988b6be1b1b28…`).
문장 대장: `docs/rent21/ledger/2017다48218.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da48218

namespace I1

/-!
## 쟁점 2017다48218-1 — 검증용(사후 검증)

법원의 결론: 매각(분양전환) 계약이 무효가 아니다
[s51] 원문: "소외인과 원고가 체결한 각 매매계약은 유효하지만"

**미증명** (vocab_gap): 다툰 점은 임대의무기간이 지난 뒤 임대사업자가 되려는 사람에게 한 매각이 유효한지다. 법원은 매수인이 등록을 마치지 않았어도 임대사업을 하기 위하여 산 계약이면 유효하다고 했는데, 매수 목적을 적을 어휘가 없다. 매수인의 등록과 매각 신고를 인정한 사실이 없어 soldToOperator = some true를 적을 수도 없다. 임대의무기간 안의 매각이라서 무효인 것은 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s51] 원문: "이 사건 호실은 임대의무기간이 지난 공공건설임대주택으로서 임대사업을 하기 위하여 이를 순차적으로 매수한" -/
  f1 : w.soldWithinDuty = some false
  /-- [s10] 원문: "임대의무기간 5년의 공공건설임대주택인 이 사건 아파트" -/
  f2 : w.dutyYears = some 5
  /-- [s10] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f3 : w.publicBuilt = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ WithinDuty w := by
  simp [WithinDuty, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soldWithinDuty := some false
    dutyYears := some 5
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다48218-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s53] 원문: "원고가 이 사건 호실의 소유권을 취득하였다고 볼 수 없다"

**미증명** (rule_gap): 임대주택을 매수한 사람은 그 주택에 관한 임대사업자 등록을 마쳐야 소유권을 취득한다는 법리와 등록 사실의 어휘가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s51] 원문: "이 사건 호실은 임대의무기간이 지난 공공건설임대주택으로서 임대사업을 하기 위하여 이를 순차적으로 매수한" -/
  f1 : w.soldWithinDuty = some false
  /-- [s10] 원문: "임대의무기간 5년의 공공건설임대주택인 이 사건 아파트" -/
  f2 : w.dutyYears = some 5
  /-- [s10] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f3 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soldWithinDuty := some false
    dutyYears := some 5
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da48218
