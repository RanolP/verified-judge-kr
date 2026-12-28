import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2022-05-12 선고 2018다294483 (임금등)

원문: precedent-kr `민사/대법원/대법원_2022-05-12_2018다294483.md` (sha256 `af18b682409004b7…`).
문장 대장: `docs/minwage6/ledger/2018다294483.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2018Da294483

namespace I1

/-!
## 쟁점 2018다294483-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s17] 원문: "강행법규인 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효라고 볼 여지가 크다"

**미증명** (other): 순환: 단축 합의가 최저임금 미달을 회피할 의도의 탈법행위인지가 이 쟁점에서 다툰 점이다. 회피 목적(w.evadePurpose)은 s17의 결론 문장 안에만 있어 전제로 받지 않는다. 대법원의 표현도 ‘무효라고 볼 여지가 크다’이고 심리 미진으로 환송했다. 특례조항 적용과 단축·실제 변경 없음까지만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "일반택시운송사업을 영위하는 피고와 근로계약을 체결한 택시운전근로자" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "피고의 사업장이 있는 대전광역시 지역" -/
  f2 : w.region = some .metro
  /-- [s11] 원문: "원고는 2013. 3. 1. 일반택시운송사업을 영위하는 피고와 근로계약을 체결한" -/
  f3 : w.workFrom = some 20130301
  /-- [s11] 원문: "운송수입금 중 일정액만 사납금 명목으로 피고에 납부하고 이를 제외한 나머지 운송수입금을 자신이 차지하며" -/
  f4 : w.fixedQuota = some true
  /-- [s13] 원문: "근로자들과 소정근로시간을 1일 6시간으로 합의하였고, 원고가 피고와 근로계약을 체결할 때에도 그 소정근로시간이 그대로 유지되었다" -/
  f5 : w.priorDayMin = some 360
  /-- [s14] 원문: "소정근로시간을 ‘1일 2교대 시 1일 4시간 20분’으로 변경하였고" -/
  f6 : w.shortened = some true
  /-- [s15] 원문: "소정근로시간이 변경되는 동안 실제 근무형태나 운행시간의 변경은 없었던 것으로 보인다" -/
  f7 : w.noRealChange = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TaxiRule w ∧ w.fixedQuota = some true ∧ w.shortened = some true ∧ w.noRealChange = some true := by
  exact ⟨⟨hf.f1, _, _, hf.f2, hf.f3, by decide⟩, hf.f4, hf.f6, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    workFrom := some 20130301
    fixedQuota := some true
    priorDayMin := some 360
    shortened := some true
    noRealChange := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다294483-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s22] 원문: "상여금이 최저임금 산정을 위한 비교대상 임금에 포함된다고 판단하였다"

**미증명** (no_facts): 상여금의 지급 조건·지급률이 단체협약 등에 정해져 있는지, 매월 1회 이상 지급되는지를 말하는 구절이 없다. ‘판시와 같은 이유로’라고만 적혀 있고 원심 판결문은 자료에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "일반택시운송사업을 영위하는 피고와 근로계약을 체결한 택시운전근로자" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "피고의 사업장이 있는 대전광역시 지역" -/
  f2 : w.region = some .metro
  /-- [s11] 원문: "원고는 2013. 3. 1. 일반택시운송사업을 영위하는 피고와 근로계약을 체결한" -/
  f3 : w.workFrom = some 20130301

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    workFrom := some 20130301 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2018Da294483
