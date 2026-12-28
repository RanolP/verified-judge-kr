import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2011-05-26 선고 2011두242 (퇴직금 부지급 처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-05-26_2011두242.md` (sha256 `762531d2773646ce…`).
문장 대장: `docs/opens65/ledger/2011두242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Du242

namespace I1

/-!
## 쟁점 2011두242-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s19] 원문: "원고의 당연퇴직 시인 1999. 11. 5.부터 그 소멸시효가 진행한다고 보아야 한다"

**미증명** (no_facts): 원고가 퇴직급여를 청구한 날(또는 실제로 퇴직한 날)이 판결문에 없어 5년이 지났는지를 사실에서 끌어낼 수 없다. 기산점이 당연퇴직일이라는 부분만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고의 당연퇴직 시인 1999. 11. 5." -/
  f1 : w.exit = some (.byLaw 19991105)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고의 공무원연금법상의 퇴직급여 지급청구권" -/
  a1 : w.right = some (.abstract .onExit)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : AccruedOn w 19991105 := by
  simp [AccruedOn, ha.a1, hf.f1, Exit.date]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.byLaw 19991105)
    right := some (.abstract .onExit) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두242-2 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s20] 원문: "피고의 채무이행의 거절을 인정함이 현저히 부당하거나 불공평하게 되는 등의 특별한 사정에 해당한다고 보기 어렵다"

**미증명** (other): 순환: 권리남용이 아니라는 결론은 법원이 다툰 점에 대해 내린 평가(¬ w.abuse)를 받아야만 나온다. 퇴직급여를 청구한 날도 판결문에 없어 시효기간의 경과도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고의 당연퇴직 시인 1999. 11. 5." -/
  f1 : w.exit = some (.byLaw 19991105)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고의 공무원연금법상의 퇴직급여 지급청구권" -/
  a1 : w.right = some (.abstract .onExit)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.byLaw 19991105)
    right := some (.abstract .onExit) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2011Du242
