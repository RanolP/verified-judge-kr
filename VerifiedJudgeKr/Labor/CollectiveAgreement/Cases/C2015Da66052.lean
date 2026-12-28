import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2019-02-14 선고 2015다66052 (임금)

원문: precedent-kr `민사/대법원/대법원_2019-02-14_2015다66052.md` (sha256 `4d4c61032f94ffb1…`).
문장 대장: `docs/cba32/ledger/2015다66052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2015Da66052

namespace I1

/-!
## 쟁점 2015다66052-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s15] 원문: "직장폐쇄 유지 및 개시의 적법성에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 영동공장 직장폐쇄 개시의 적법성(defensive = some false)이 피고의 상고이유로 다툰 점 자체다. 점거될 우려가 있다는 이유로 개시된 것에 불과하다는 사정에서 상당성 결여를 끌어내는 규칙은 없다. 쟁의행위 개시 전의 직장폐쇄라는 인정도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2015다66052-2 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s15] 원문: "직장폐쇄 유지 및 개시의 적법성에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 2011. 7. 12. 이후의 유지가 방어수단으로서 상당성을 잃은 공격적 직장폐쇄인지(defensive = some false)가 피고의 상고이유로 다툰 점 자체다. 쟁의행위를 중단했다고 말하는 구절도 없다. 변질(Turned)의 사실 요건 가운데 복귀 의사 표시와 직장폐쇄 계속만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들 노조가 2차로 업무복귀 의사를 표시한 2011. 7. 12." -/
  f1 : w.returnDeclared = some true
  /-- [s14] 원문: "이후에도 피고가 직장폐쇄를 유지한 것" -/
  f2 : w.lockoutKept = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.returnDeclared = some true ∧ w.lockoutKept = some true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2015Da66052
