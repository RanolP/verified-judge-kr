import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1994-10-28 선고 94다26615 (체불임금)

원문: precedent-kr `민사/대법원/대법원_1994-10-28_94다26615.md` (sha256 `ac5b372dc936abdb…`).
문장 대장: `docs/overt56/ledger/94다26615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C94Da26615

namespace I1

/-!
## 쟁점 94다26615-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s8] 원문: "위 가족수당 및 근속수당은 통상임금의 범위에 포함시킬 수 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 회사에서 지급하는 가족수당은 배우자, 자녀, 동거하는 부모가 있는 근로자에게만 지급되고 있는 것" -/
  f1 : w.recipients = some .byFamily

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inl hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .byFamily }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다26615-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s8] 원문: "위 가족수당 및 근속수당은 통상임금의 범위에 포함시킬 수 없다고 할 것이다"

**미증명** (rule_gap): 옛 법리다. 이 판결은 근속수당이 장기근속자를 우대하는 은혜적 성격이어서 근로의 질과 관계없다고 했으나, 규칙(Recipients.byJob)은 근속기간을 근로와 관련된 기준으로 보아 일률성을 인정한 2012다89399를 따른다. 은혜적 성격이라는 부분은 다툰 점에 대한 법원의 평가여서 전제로 받지 않았다. 지급 주기와 소정근로 대가성을 말하는 구절이 없어 규칙이 통상임금이라는 결론까지 내지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "근속수당은 3년 이상 근속한 근로자에게만 근속한 기간에 따라 정하여 놓은 금액을 지급하는 것" -/
  f1 : w.recipients = some .byJob

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .byJob }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C94Da26615
