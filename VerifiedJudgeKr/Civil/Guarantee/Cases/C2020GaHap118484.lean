import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울남부지방법원 2022-08-23 선고 2020가합118484 (청구이의)

원문: precedent-kr `민사/하급심/서울남부지방법원_2022-08-23_2020가합118484.md` (sha256 `3aefee5f2bb1963c…`).
문장 대장: `docs/guar428/ledger/2020가합118484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2020GaHap118484

namespace I1

/-!
## 쟁점 2020가합118484-1 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s42] 원문: "이 사건 회생계획에 따라 주채무인 (회사명 생략)의 주채무가 감경 또는 면제되었더라도 연대보증채무인 원고의 채무가 동일한 비율로 감경 또는 면제된다고 볼 수 없고"

**미증명** (other): 순환. 다툰 점이 곧 인가 뒤에 채권을 양수한 기술보증기금에도 특칙이 적용되는지(w.fundReduction)이다. 특칙이 인가 시점의 채권자가 기금일 것을 요구한다는 규칙과 채권을 양수한 시기를 말하는 값이 없어 ¬ w.fundReduction을 사실에서 끌어내지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "인가된 회생계획에 따르면 기보그린의 회생채권인 이 사건 사채채권 1,532,257,462원(원금 15억 원, 개시 전 이자 32,257,462원의 합계) 중 79%(1,210,483,395원)에 대해서는 출자전환하고(신주발행 효력발생일: 회생계획 인가일), 나머지 21%(321,774,067원)에 대해서는 9년간(2015년부터 2023년까지) 분할하여 현금으로 변제하고, 개시 후 이자는 전액 면제하는 것으로 권리가 변경되었다" -/
  f1 : w.cut = .plan
  /-- [s17] 원문: "피고(당시 기술신용보증기금. 기술신용보증기금법이 2016. 3. 29. 기술보증기금법으로 개정되어 2016. 9. 30. 시행되면서 피고가 되었다. 명칭 변경 전후를 모두 피고라 한다)는 2015. 5. 12. 기보그린과, 기보그린이 피고에게 부담하는 구상채무의 일부 변제에 갈음하여 이 사건 사채채권 및 (회사명 생략)의 주식 142,410주(위 출자전환으로 인해 취득한 것으로 보인다)를 양도받는 내용의 대물변제계약을 체결하였고, 이에 따라 기보그린이 피고에게 (회사명 생략)에 대한 회생채권을 모두 양도한 후" -/
  f2 : w.nationalFund = true
  /-- [s16] 원문: "2014. 7. 21. 회생계획인가 결정을 각 받았는데" -/
  f3 : w.planOn = 20140721

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.fundReduction → ¬ CutReaches w := by
  intro h c
  exact c.2.1 (Or.inr ⟨hf.f1, fun x => h x.2.2⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .plan
    nationalFund := true
    planOn := 20140721 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2020GaHap118484
