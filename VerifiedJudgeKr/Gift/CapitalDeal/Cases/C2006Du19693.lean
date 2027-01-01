import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-03-19 선고 2006두19693 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-03-19_2006두19693.md` (sha256 `71a612f98b6af2c9…`).
문장 대장: `docs/gift38/ledger/2006두19693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2006Du19693

namespace I1

/-!
## 쟁점 2006두19693-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s20] 원문: "원고가 얻게 되는 증여의제이익은 존재하지 않는다고 판단한 것은 위와 같은 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: both_negative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제31조 제6항을 적용하여 이월결손금보전액에 원고의 주식 지분율을 곱한 금액을 증여의제이익으로 산정하여 증여세를 부과" -/
  f1 : w.basis = some .specificCorp
  /-- [s20] 원문: "이 사건 채무면제 전후 1주당 가액이 모두 부수인 사실" -/
  f2 : w.bothNegative = true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  have hg := (h.gain (Or.inr hf.f1)).1
  rw [hf.f2] at hg
  exact Bool.noConfusion hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    bothNegative := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2006Du19693
