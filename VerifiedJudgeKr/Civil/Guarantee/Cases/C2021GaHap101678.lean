import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울회생법원 2022-05-25 선고 2021가합101678 (채권조사확정재판에대한이의의소)

원문: precedent-kr `민사/하급심/서울회생법원_2022-05-25_2021가합101678.md` (sha256 `ee8c15e7b1071340…`).
문장 대장: `docs/guar428/ledger/2021가합101678.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2021GaHap101678

namespace I1

/-!
## 쟁점 2021가합101678-1 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s54] 원문: "권리변경이 이루어짐에 따라 이 사건 회생채권도 그와 동일한 비율로 감면되었는바"

**미증명** (other): 순환. 다툰 점이 곧 보증인의 회생절차가 먼저 개시된 때에도 신용보증기금법 제30조의3에 따라 감면이 연대보증채무에 미치는지(w.fundReduction)이다. 이 평가를 사실에서 끌어내는 규칙이 없고, 채무자회생법 제126조·제127조(현존액주의)와의 관계도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "인가된 회생계획안에 따라 위 회생채권 중 원금 및 개시전이자의 85.5%에 해당하는 1,022,733,492원은 출자전환하고, 개시후이자는 면제하며, 14.5%에 해당하는 173,446,031원을 현금으로 변제하기로 하는 권리변경이 이루어졌다" -/
  f1 : w.cut = .plan
  /-- [s45] 원문: "원고가 중소기업의 채권자인 경우에 예외적으로 채무자회생법 제250조 제2항에도 불구하고" -/
  f2 : w.nationalFund = true
  /-- [s17] 원문: "14.5%에 해당하는 173,446,031원을 현금으로 변제하기로 하는 권리변경이 이루어졌다" -/
  f3 : w.principal = 173446031
  /-- [s16] 원문: "원고는 △스포츠를 대위하여 2021. 4. 7. 신한은행에 1,199,498,155원을 변제하였다" -/
  f4 : 1199498155 ≤ w.burden
  /-- [s17] 원문: "2021. 7. 8. 회생계획 인가결정이 내려졌으며" -/
  f5 : w.planOn = 20210708

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.fundReduction → w.fullPromise ≠ some true → CutReaches w := by
  intro h hp
  refine ⟨by rw [hf.f1]; decide, fun p => ?_, Or.inr hp⟩
  rcases p with p | p
  · rw [hf.f1] at p
    cases p
  · exact p.2 ⟨hf.f2, by rw [hf.f5]; decide, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .plan
    nationalFund := true
    principal := 173446031
    burden := 1199498155
    planOn := 20210708 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2021GaHap101678
