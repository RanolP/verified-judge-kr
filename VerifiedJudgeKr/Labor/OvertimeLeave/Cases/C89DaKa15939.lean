import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1990-11-27 선고 89다카15939 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1990-11-27_89다카15939.md` (sha256 `a21c9c4ee14872da…`).
문장 대장: `docs/overt56/ledger/89다카15939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C89DaKa15939

namespace I1

/-!
## 쟁점 89다카15939-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s17] 원문: "실제 근무실적을 기초로 한 제법정수당의 성질을 띤 것이어서 통상임금에 포함시킬 수 없다고 할 것이다."

**미증명** (vocab_gap): 시간외·야간·휴일근무의 수당조로 직급별 정액을 주는 수당을 담을 필드가 없다. statutoryAllowance는 '통상임금을 기초로 산정되는 법정수당'인데 이 수당은 통상임금이 아니라 직급별 정액으로 정해졌다. 제법정수당의 성질을 띤다는 것은 다툰 점에 대한 법원의 평가여서 인정사실로 받지 않았다. 근무일수에 미달해도 일할 지급하므로 고정성을 깨는 조건으로도 부정 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "근무수당은 월 20일 이상의 근무실적이 있는 자에 대하여 시간외, 야간, 휴일근무의 수당조로 직급별 금액을 정하여 고정급으로 지급하는 금액으로서" -/
  f1 : w.condDays = some 20
  /-- [s9] 원문: "위 근무실적에 미달한 직원에게는 현업원인 경우는 일할 계산으로 당월의 근무일수 1일에 대하여 20분의 1로" -/
  f2 : w.proRata = some true
  /-- [s9] 원문: "매월 고정액 또는 감액조정액으로 지급키로 한 것으로서" -/
  f3 : w.schedule = some .periodic

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    condDays := some 20
    proRata := some true
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89다카15939-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s18] 원문: "이것 역시 위에서 본 통상임금의 개념에 비추어 통상임금에 포함시킬 수 없음이 명백하다고 하겠다."

**미증명** (no_facts): 근무성적과 관계없이 최소한 지급하는 금액이 있는지(guaranteed)를 말하는 구절이 없어 순수한 성과급이라고 할 수 없다. 최소 보장액이 없다면 통상임금이 아니라는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "상여수당은 피고 회사의 연간 사업실적과 직원의 근무성적에 따라 연 2회 지급하도록 되어 있으므로" -/
  f1 : w.performance = some true
  /-- [s18] 원문: "연 2회 지급하도록 되어 있으므로" -/
  f2 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.guaranteed = some false → ¬ Ordinary w := by
  exact fun h => not_ordinary_of_notForWork w (Or.inr (Or.inl ⟨hf.f1, h⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performance := some true
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C89DaKa15939
