import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-12-26 선고 97누16404 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누16404.md` (sha256 `086cb3f7333cb96f…`).
문장 대장: `docs/pit_onehouse/ledger/97누16404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu16404

namespace I1

/-!
## 쟁점 97누16404-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이에 기초한 원심의 위 판단 역시 앞서 본 당원의 견해에 부합하는 것으로서 정당하며"

이 판결이 스스로 세운 법리로 증명함: transfer_timing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "원고가 원심판시 제1부동산을 1987. 12. 17. 취득하였다가" -/
  f3 : w.acquired = some 19871217
  /-- [s9] 원문: "이를 소외 1에게 매도하면서 1992. 10. 22. 위 소외 1 앞으로 소유권이전등기를 경료하여 주었고" -/
  f4 : ∃ p, w.saleDeal = some { paid := p, reg := some 19921022 }
  /-- [s9] 원문: "소외 2로부터 원심판시 제2부동산을 매수하면서 이에 대하여 1991. 6. 29. 원고 앞으로 소유권이전등기를 경료한 사실" -/
  f5 : ∃ p, w.others = [{ how := .bought, deal := some { paid := p, reg := some 19910629 } }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 구 소득세법시행령 제53조 제1항 제2호가 원고의 주장처럼 대금을 청산하기 전에 소유권이전등기를 한 경우에는 등기부에 기재된 등기접수일을 자산의 취득시기 및 양도시기로 간주하도록 규정하고 있으며" -/
  a1 : (∀ d, w.saleDeal = some d → ∃ p, d.paid = some p ∧ 19921022 < p) ∧ (∀ o, o ∈ w.others → ∀ d, o.deal = some d → ∃ p, d.paid = some p ∧ 19910629 < p)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w.soldDated.othersDated := by
  obtain ⟨p, hs⟩ := hf.f4
  obtain ⟨q, ho⟩ := hf.f5
  obtain ⟨p', hp, hpl⟩ := ha.a1.1 _ hs
  obtain ⟨q', hq, hql⟩ := ha.a1.2 _ (by rw [ho]; exact List.mem_singleton.mpr rfl) _ rfl
  simp only at hp hq
  subst hp
  subst hq
  have e1 : dealDate { paid := some p', reg := some 19921022 } = some 19921022 := by
    simp [dealDate, settleDate, hpl]
  have e2 : dealDate { paid := some q', reg := some 19910629 } = some 19910629 := by
    simp [dealDate, settleDate, hql]
  rw [dated_eq (t := 19921022) hs e1 ho]
  apply not_oneHouse_of_not_single
  refine not_single_of_only _ _ ⟨List.mem_singleton.mpr rfl, ⟨Or.inl rfl, by simp [IsHouse], ?_⟩, fun o' h _ => List.mem_singleton.mp h⟩ ?_
  · intro t ht
    cases ht
    simp [Holding.heldAt, e2]
  · simp [e2, TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, plusYears, plusMonths, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19871217
    saleDeal := some { paid := some 19921101, reg := some 19921022 }
    others := [{ how := .bought, deal := some { paid := some 19910701, reg := some 19910629 } }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨some 19921101, ?_⟩, ⟨some 19910701, ?_⟩⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu16404
