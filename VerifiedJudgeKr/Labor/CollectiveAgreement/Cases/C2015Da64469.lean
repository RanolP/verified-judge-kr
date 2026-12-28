import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-04-12 선고 2015다64469 (임금)

원문: precedent-kr `민사/대법원/대법원_2018-04-12_2015다64469.md` (sha256 `d0233dbc11ff98b4…`).
문장 대장: `docs/cba32/ledger/2015다64469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2015Da64469

namespace I1

/-!
## 쟁점 2015다64469-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s13] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (other): 순환: 영동공장 직장폐쇄가 방어수단으로 상당한지(¬ defensive)가 상고이유로 다툰 점 자체다. 영동공장에 쟁의행위를 하는 조합원이 없었고 결품 우려가 크지 않았다는 사정에서 상당성 결여를 끌어내는 규칙은 없고, 쟁의행위 개시 전의 직장폐쇄라는 인정도 없어 Preemptive로도 갈 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들 중 영동지회 소속 조합원들에 대하여 그 직장폐쇄 기간 동안의 임금 지급 의무" -/
  f1 : w.lockoutWage = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다64469-2 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s22] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (other): 순환: 복귀 의사의 진정성(genuineReturn)과 2011. 7. 12. 이후의 유지가 공격적 직장폐쇄(aggressive)인지가 상고이유로 다툰 점 자체다. 변질(Turned)의 사실 요건인 쟁의행위 중단, 복귀 의사 표시, 직장폐쇄 계속만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고들 노조가 쟁의행위를 중단하고 업무 복귀를 결정하기에 이른 상황" -/
  f1 : w.strikeStopped = some true
  /-- [s20] 원문: "원고들 노조가 2011. 7. 12.자로 표시한 2차 업무 복귀 의사표시" -/
  f2 : w.returnDeclared = some true
  /-- [s20] 원문: "피고 회사가 이 무렵에도 계속하여 아산공장에 대한 직장폐쇄를 유지한 것" -/
  f3 : w.lockoutKept = some true
  /-- [s20] 원문: "아산지회 소속 조합원들에 대하여 2011. 7. 12.부터 2011. 8. 22.까지의 임금 지급 의무" -/
  f4 : w.lockoutWage = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.strikeStopped = some true ∧ w.returnDeclared = some true ∧ w.lockoutKept = some true := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeStopped := some true
    returnDeclared := some true
    lockoutKept := some true
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2015Da64469
