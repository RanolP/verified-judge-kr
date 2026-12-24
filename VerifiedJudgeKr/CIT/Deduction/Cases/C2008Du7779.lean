import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2009-06-23 선고 2008두7779 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-23_2008두7779.md` (sha256 `edf4a22a36f98854…`).
문장 대장: `docs/cit19/ledger/2008두7779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2008Du7779

namespace I1

/-!
## 쟁점 2008두7779-1 — 보정용

법원의 결론: 손금에 산입한다
[s12] 원문: "앞서 본 법리와 기록에 비추어 보면 원심의 이러한 판단은 정당하고"

**미증명** (other): 다툼은 보전금이 사업상 필요하고 통상적인 비용인가, 사회질서에 심히 반하는가이다. '통상적'은 손비 정의 자체이고 인정 사정(해지 사태 방지, 타 은행 관행)을 손금으로 잇는 원자 사실 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "주택은행과 같이 신탁업을 겸영하던 다른 시중은행들도 1998년경 주택은행의 위 방식과 같거나 유사한 방식으로 그 고유계정으로부터 실적배당신탁계정의 손실에 대한 보전금을 지출하였던 점" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두7779-2 — 보정용

법원의 결론: 손금에 산입한다
[s15] 원문: "결국 이 사건 보전금의 지출은 접대비에 해당하지 않는다고 할 것이어서"

이 판결이 스스로 세운 법리로 증명함: not_hospitality
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 보전금은 접대, 향응, 오락, 답례 등의 방식으로 지출된 것이 아니고" -/
  f1 : w.notByHospitality = true

theorem holding (w : World) (hf : Findings w) : NotEntertainment w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    notByHospitality := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C2008Du7779
