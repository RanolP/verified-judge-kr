import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1997-02-11 선고 96누4886 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누4886.md` (sha256 `af21a46041a869e6…`).
문장 대장: `docs/cit28/ledger/96누4886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu4886

namespace I1

/-!
## 쟁점 96누4886-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s10] 원문: "비업무용 부동산에 해당하지 아니한다고 판단하였는바, 원심의 위와 같은 판단은 앞서 본 법리에 비추어 정당하다"

**미증명** (rule_gap): '의무적으로 확보하지 않으면 안 되는 범위'라는 법원의 결론을 mandatoryHolding으로, 그 문장의 일부를 noMinimumAreaRule = false로 받아야 성립한다(순환). 인가 조건에 따른 의무 보유를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "허가 등의 기준으로 정한 바에 따라" -/
  f1 : w.noMinimumAreaRule = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "의무적으로 확보하지 아니하면 안 되는 범위 내의 토지라고 봄이 상당" -/
  a1 : w.mandatoryHolding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noMinimumAreaRule := false
    mandatoryHolding := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C96Nu4886
