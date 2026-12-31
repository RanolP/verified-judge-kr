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

이 판결이 스스로 세운 법리로 증명함: guarantor_plan_cap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 회생절차에서 2015. 1. 22. 인가된 회생계획" -/
  f1 : w.guarantorPlanOn = some 20150122
  /-- [s17] 원문: "피고는 2016. 12. 29. 피보험자인 엘지유플러스에 보험금 1,301,500,000원을 지급하였고, 이후 주채무자인 케이사이니지에 대한 담보권을 실행하여 747,619,820원(이하 ‘주채무자의 변제 등 금액’이라 한다)을 회수하였다" -/
  f2 : w.debtPaidFrom = some 20161229

theorem holding (w : World) (hf : Findings w) : GuarantorPlanCapped w := by
  exact ⟨20150122, 20161229, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guarantorPlanOn := some 20150122
    debtPaidFrom := some 20161229 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019Da227190
