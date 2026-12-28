import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울지방법원 2003-10-23 선고 2003가합14244 (보증채무금 등)

원문: precedent-kr `민사/하급심/서울지방법원_2003-10-23_2003가합14244.md` (sha256 `13c35333017400dd…`).
문장 대장: `docs/guar428/ledger/2003가합14244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2003GaHap14244

namespace I1

/-!
## 쟁점 2003가합14244-1 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s26] 원문: "원칙적으로 원고는 보증인인 위 피고에 대하여 위 정리계획에 관계없이 본래의 채권 전액을 청구할 수 있다고 할 것이나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "② 정리절차개시 결정일 전일인 1998. 7. 22.까지의 경과이자는 면제하고, 정리절차개시 결정일인 1998. 7. 23.부터 2001. 12. 31.까지의 이자는 출자전환하며, 2002. 1. 1.부터 원금 변제일까지의 이자는 면제하고, ③ 출자전환은 액면 5,000원권의 기명식 우선주식을 주당 750,000원씩에 배정하되, 1주 미만의 단수 주식은 절사하여 무상소각하고, 신주발행의 효력발생일은 정리계획인가 결정일로부터 20일이 경과하는 날로 하기로 하는 내용의 정리계획 변경계획을 인가하였다" -/
  f1 : w.cut = .reorgPlan

theorem holding (w : World) (hf : Findings w) : ¬ CutReaches w := by
  exact not_cutReaches_of_reorg w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .reorgPlan }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003가합14244-2 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s26] 원문: "신주 307주(227주 + 80주)의 시가 상당액은 위 피고의 보증채무에서 공제되어야 할 것이므로"

**미증명** (rule_gap): 출자전환으로 받은 신주의 시가 상당액만큼 변제된 것으로 본다는 법리가 규칙에 없다. 신주 수(307주)와 시가(1주 5,000원)는 인정사실에 있으나 w.uncutPrincipal과 잇는 규칙이 없고, 공제한 뒤의 잔액을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "② 정리절차개시 결정일 전일인 1998. 7. 22.까지의 경과이자는 면제하고, 정리절차개시 결정일인 1998. 7. 23.부터 2001. 12. 31.까지의 이자는 출자전환하며, 2002. 1. 1.부터 원금 변제일까지의 이자는 면제하고, ③ 출자전환은 액면 5,000원권의 기명식 우선주식을 주당 750,000원씩에 배정하되, 1주 미만의 단수 주식은 절사하여 무상소각하고, 신주발행의 효력발생일은 정리계획인가 결정일로부터 20일이 경과하는 날로 하기로 하는 내용의 정리계획 변경계획을 인가하였다" -/
  f1 : w.cut = .reorgPlan
  /-- [s19] 원문: "위 금 244,008,361원의 70%인 금 170,805,853원에 대하여 주당 750,000원씩 산정하여 주식 227주로 출자전환하고" -/
  f2 : 170805853 ≤ w.burden

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PlanException w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .reorgPlan
    burden := 170805853 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C2003GaHap14244
