import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2007-01-11 선고 2004두8538 (토지수용이의재결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-01-11_2004두8538.md` (sha256 `abaaaa7f9f5fae91…`).
문장 대장: `docs/plan48/ledger/2004두8538.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2004Du8538

namespace I1

/-!
## 쟁점 2004두8538-1 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s13] 원문: "이 사건 이의재결이 취소되면 원고의 신청에 따른 수용재결이 이루어질 수 있어"

**미증명** (vocab_gap): 실시계획에서 정한 사업시행기간 안에 수용재결을 신청했다는 인정(s13)은 있으나 시행기간의 끝 날과 신청일이 적혀 있지 않다. 어휘는 두 날짜(periodEnd, appliedOn)로만 말할 수 있어 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 사업 실시계획인가가 취소되지 않고 있었던 이상" -/
  f1 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두8538-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s18] 원문: "그러한 사정만으로는 실시계획인가에 중대하고도 객관적으로 명백한 흠이 있다고는 할 수 없다"

**미증명** (no_facts): 순환: 실시계획인가가 당연무효인지를 다투었고 법원은 중대하고 명백한 흠이 있다고 할 수 없다고만 했다. 이를 전제로 받으면 순환이다. 시행자 지정과 시설결정이 당연무효가 아니라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 사업 실시계획인가가 취소되지 않고 있었던 이상" -/
  f1 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2004Du8538
