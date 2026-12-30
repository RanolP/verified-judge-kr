import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2010-01-28 선고 2007다76566 (임금)

원문: precedent-kr `민사/대법원/대법원_2010-01-28_2007다76566.md` (sha256 `41124e35f5f8b91a…`).
문장 대장: `docs/cba32/ledger/2007다76566.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2007Da76566

namespace I1

/-!
## 쟁점 2007다76566-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하다
[s11] 원문: "피고의 이 사건 직장폐쇄는 정당한 쟁의행위이고, 따라서 피고로서는 원고들에 대하여 이 사건 직장폐쇄 기간 동안의 임금지급 의무를 면한다고 판단한 제1심의 견해를 그대로 유지한 조치는 정당한 것으로 수긍할 수 있고"

**미증명** (other): 순환: 직장폐쇄의 정당성(defensive)이 다툰 점 자체다. 또 대법원 판결문은 제1심이 인용한 사실관계를 옮겨 적지 않아 쟁의행위 개시일과 직장폐쇄일이 없고, StrikeFirst도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들에 대하여 이 사건 직장폐쇄 기간 동안의 임금지급 의무" -/
  f1 : w.lockoutWage = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2007Da76566
