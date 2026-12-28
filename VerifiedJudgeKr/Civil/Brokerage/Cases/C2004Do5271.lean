import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2004-11-12 선고 2004도5271 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2004-11-12_2004도5271.md` (sha256 `942875a9c6a95607…`).
문장 대장: `docs/broker33/ledger/2004도5271.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2004Do5271

namespace I1

/-!
## 쟁점 2004도5271-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s14] 원문: "피고인이 취득한 판시 금원 또한 부동산중개업법 제15조 제2호에 의하여 초과수수가 금지되는 중개업자의 수수료 등 금품에는 해당하지 않는다고 봄이 상당하다"

**미증명** (vocab_gap): 순환: 다투어진 점이 중개행위인지이므로 중개행위가 아니라는 판단을 전제로 받을 수 없다. 소유자에게 확정액을 주고 손익을 떠안으며 소유자를 대리해 토지를 조성·매도한 사실은 알선한 사람도 거래당사자도 아닌 구실이어서 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제주시 (지번 1 생략) 과수원 5,150㎡" -/
  f1 : w.object = some .land
  /-- [s12] 원문: "부동산중개업법 제15조 제2호에 의하여 초과수수가 금지되어 있는 수수료 등에 해당한다고 본 원심의 판단" -/
  f2 : w.charge = some .overFee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LiabilityAct w → ¬ Violation w := by
  intro h v
  simp only [Violation, hf.f2] at v
  exact h v.2.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    charge := some .overFee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2004Do5271
