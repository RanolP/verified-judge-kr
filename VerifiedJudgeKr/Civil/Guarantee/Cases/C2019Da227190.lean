import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2023-05-18 선고 2019다227190 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2023-05-18_2019다227190.md` (sha256 `8ac7cf3818634ef2…`).
문장 대장: `docs/guar428/ledger/2019다227190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019Da227190

namespace I1

/-!
## 쟁점 2019다227190-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s38] 원문: "주채무자의 변제 등으로 주채무가 일부 소멸하는 경우 보증인의 변제액 산정에 관한 법리를 오해하여"

**미증명** (rule_gap): 다툰 점은 보증인 자신의 회생계획으로 보증채무가 감면된 뒤에도 주채무자의 변제로 줄어든 주채무가 변제의무의 한도가 되는지다. 법원은 일부보증과 비슷하다는 법리로 답했는데 규칙은 보증인의 회생계획을 다루지 않는다. 주채무자 쪽의 변제가 회생계획의 예외에 들지 않는다는 것만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "담보권을 실행하여 747,619,820원(이하 ‘주채무자의 변제 등 금액’이라 한다)을 회수하였다" -/
  f1 : w.cut = .satisfied

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ PlanException w := by
  exact not_planException w (by rw [hf.f1]; decide) (by rw [hf.f1]; decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .satisfied }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019Da227190
