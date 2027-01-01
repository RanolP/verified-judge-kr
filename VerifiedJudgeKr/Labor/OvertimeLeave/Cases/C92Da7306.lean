import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-05-22 선고 92다7306 (임금)

원문: precedent-kr `민사/대법원/대법원_1992-05-22_92다7306.md` (sha256 `923741ee96a001fe…`).
문장 대장: `docs/overt56/ledger/92다7306.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C92Da7306

namespace I1

/-!
## 쟁점 92다7306-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "통상임금에 포함되지 않는다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: varies_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일정한 키로를 초과하여 운행한 버스운전사에게 기본급 외에 매 근무일마다 일정액의 ‘연장키로수당’을" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "춘천지방법원 1992.1.24. 선고" -/
  f2 : w.lowerRuling = some 19920124
  /-- [s10] 원문: "원심의 위 사실인정과 판단은 정당하고" -/
  f3 : w.parallel = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 19920124
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다7306-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "통상임금에 포함되지 않는다고 판단하였는바"

**미증명** (rule_gap): 옛 법리: 이 판결은 실제 근무 여부에 따라 지급되는 임금이면 매 근무일마다 일정액을 주는 수당도 통상임금에서 뺐다. 규칙은 근무한 날마다 같은 금액을 주는 것을 고정성을 깨는 사유로 보지 않는 2012다89399를 따르므로 부정 결론이 서지 않는다. 소정근로 대가성을 말하는 구절이 없어 규칙이 통상임금이라는 결론까지 내지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "안내원이 없는 버스를 운행한 운전사에 대하여도 매 근무일마다 일정액의 ‘개폐수당’을" -/
  f1 : w.recipients = some .byJob

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .byJob }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92다7306-3 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s14] 원문: "성질상 통상임금의 범위에 포함시킬수 없다고 할 것이다"

**미증명** (rule_gap): 옛 법리: 이 판결은 근속수당이 은혜적 성격이어서 근로의 질과 관계가 없고 정기적·일률적인 고정급이 아니라고 했다. 규칙은 근속기간을 근로자의 숙련도와 관련된 기준으로 보아 일률성을 인정하는 2012다89399를 따르므로 이 이유로는 부정 결론이 서지 않는다. 근로의 질과 관계가 없다는 판단은 다툼 자체여서 전제로 받지 않았다. 소정근로 대가성을 긍정하는 구절도 없어 규칙이 통상임금이라는 결론까지 내지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "만 1년 이상 근속한 운전사에게 1년당 판시와 같은 정액의 근속수당을 근속연한에 따라 가산하여 지급하기로 약정된 사실" -/
  f1 : w.recipients = some .byJob

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .byJob }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C92Da7306
