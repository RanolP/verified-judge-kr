import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1995-05-09 선고 94누14827 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-05-09_94누14827.md` (sha256 `ff9466e18399999d…`).
문장 대장: `docs/pit98/ledger/94누14827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C94Nu14827

namespace I1

/-!
## 쟁점 94누14827-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s8] 원문: "1980.12.30.을 취득일자로 보고 한 이 사건 부과처분은 위법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: liquidation_distribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994.12.22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이 때를 그 취득시기로 보아야 하는바" -/
  f3 : w.acquisition = true
  /-- [s8] 원문: "1990.12.28. 원고 앞으로 1980.12.30. 청산종결로 인한 잔여재산분배를 원인으로 하는 소유권이전등기를 마쳤으며" -/
  f4 : w.kind = .other
  /-- [s8] 원문: "1990.12.28. 원고 앞으로 1980.12.30. 청산종결로 인한 잔여재산분배를 원인으로 하는 소유권이전등기를 마쳤으며" -/
  f5 : w.reg = some 19901228
  /-- [s8] 원문: "1980.12.30. 청산종결로 인한 잔여재산분배를 원인으로 하는 소유권이전등기" -/
  f6 : w.regCause = some 19801230
  /-- [s8] 원문: "1980.12.30.을 취득일자로 보고 한 이 사건 부과처분" -/
  f7 : w.premise = some (.on 19801230)
  /-- [s8] 원문: "분배결의가 성립된 시점은 분배결의서 등에 기재된 1980.12.30.이 아니라 1인 주주인 원고가 잔여재산분배를 받기로 하고 관련서류를 작성한 후 공증한 때인 1990.12.22.로 봄이 타당하고" -/
  f8 : w.distributionResolved = some 19901222

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  exact Timing.unlawful (.distribution 19901222 hf.f3 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) hf.f8) hf.f7 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    acquisition := true
    kind := .other
    reg := some 19901228
    regCause := some 19801230
    distributionResolved := some 19901222
    premise := some (.on 19801230) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C94Nu14827
