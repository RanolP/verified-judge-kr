import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2022-09-29 선고 2017다242928 (미지급임금청구[택시회사가 운송수입금 전액관리제와 정액급여제를 시행하되 단체협약에 따라 소속 택시기사들의 실제 운송수입금 납부액이 기준 운송수입금액에 미치지 못하면 월 정액급여에서 그 미달액을 공제한 것의 효력 등이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2022-09-29_2017다242928.md` (sha256 `480ab3bcd72dcb6a…`).
문장 대장: `docs/minwage6/ledger/2017다242928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017Da242928

namespace I1

/-!
## 쟁점 2017다242928-1 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s42] 원문: "이 사건 공제가 이루어진 이후의 급여를 기준으로 비교대상 임금을 계산한 후 이를 최저임금액과 비교하는 방식으로 판단하여야 한다"

**미증명** (rule_gap): 규칙의 w.wage는 이미 정해진 비교대상 임금을 받을 뿐이고, 단체협약에 따른 공제가 있을 때 공제 전 급여와 공제 후 급여 가운데 무엇으로 비교하는지에 관한 규칙이 없다. 이 판결의 법리(전액관리제에서 기준 운송수입금 미달액을 공제하면, 근로자가 운송수입금을 납부하지 않아 공제액이 생기거나 늘었다는 등의 특별한 사정이 없는 한 공제 후 급여로 비교한다)를 옮기려면 공제의 근거·종류와 운송수입금 전액 납부 여부를 담는 필드가 있어야 한다. 실제 미달 여부는 정하지 않고 환송했으며 급여·공제액의 액수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고들은 피고 소속 택시운수종사자(택시운전근로자)로 근무한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s10] 원문: "피고는 군산시에서 택시운송사업을 영위하는 회사" -/
  f2 : w.region = some .city
  /-- [s18] 원문: "소속 택시운수종사자들로부터 운송수입금 전액을 납부받고" -/
  f3 : w.fixedQuota = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2017Da242928
