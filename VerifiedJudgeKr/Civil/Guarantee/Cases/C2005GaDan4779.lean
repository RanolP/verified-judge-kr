import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대구지방법원 2005-12-28 선고 2005가단4779 (청구이의)

원문: precedent-kr `민사/하급심/대구지방법원_2005-12-28_2005가단4779.md` (sha256 `0e1988b89e065512…`).
문장 대장: `docs/guar428/ledger/2005가단4779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2005GaDan4779

namespace I1

/-!
## 쟁점 2005가단4779-1 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s32] 원문: "부종성의 법리상 주채무의 감축으로 인하여 연대보증채무의 범위도 그와 동일하게 감축된다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: judged_guarantor_cut
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고들은 연대하여 피고에게 5,000만 원 및 이에 대한 지연손해금을 지급하라" -/
  f1 : 50000000 ≤ w.burden
  /-- [s20] 원문: "원고 전순화는 피고에게 48,500,000원을 지급하되" -/
  f2 : w.principal = 48500000
  /-- [s22] 원문: "강제조정결정(이하 ‘이 사건 강제조정결정’이라고만 한다)을 하였고, 그 결정은 그 무렵 확정되었다" -/
  f3 : w.cut ≠ .plan ∧ w.cut ≠ .reorgPlan
  /-- [s17] 원문: "같은 법원으로부터 2002. 10. 2. “원고들은 연대하여" -/
  f4 : w.guarantorJudgedOn = some 20021002
  /-- [s20] 원문: "2003. 12. 3. “1. 원고 전순화는 피고에게" -/
  f5 : w.cutOn = some 20031203

theorem holding (w : World) (hf : Findings w) : w.fullPromise ≠ some true → Reduced w ∧ CutAfterJudgment w := by
  intro hp
  refine ⟨Or.inr (Or.inl ⟨not_planException w hf.f3.1 hf.f3.2, hf.f3.1, ?_, Or.inr hp⟩), 20021002, 20031203, hf.f4, hf.f5, by decide⟩
  have h1 := hf.f1
  have h2 := hf.f2
  exact Int.lt_of_lt_of_le (by rw [h2]; decide) h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    burden := 50000000
    principal := 48500000
    cut := .agreement
    guarantorJudgedOn := some 20021002
    cutOn := some 20031203 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2005GaDan4779
