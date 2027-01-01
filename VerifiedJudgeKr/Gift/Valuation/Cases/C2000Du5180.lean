import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-05-14 선고 2000두5180 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-14_2000두5180.md` (sha256 `d4dcdeb4881b7921…`).
문장 대장: `docs/inh60/ledger/2000두5180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du5180

namespace I1

/-!
## 쟁점 2000두5180-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "같은 취지의 원심판결은 정당하고, 거기에 원고들이 상고이유로 주장하는 바와 같은 비상장주식의 평가에 관한 법리오해, 판례위반 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: revaluation_gain_not_debt, tax_debt_certain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 상속개시 당시로서는" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "이 사건 자산의 평가차익에 대한 장래의 법인세 등" -/
  f3 : w.futureTax = some .revaluationGain
  /-- [s9] 원문: "이 사건 상속개시 당시로서는 법인의 해산이라는 법률관계가 구체적으로 확정되지 아니하여" -/
  f4 : w.dissolved = some false

theorem holding (w : World) (hf : Findings w) : FutureTaxNotDebt w := by
  refine ⟨by simp [OldLaw, hf.f1], _, hf.f3, fun h => ?_⟩
  have h' : w.dissolved = some true := h
  rw [hf.f4] at h'
  cases h'

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .unlistedShare
    futureTax := some .revaluationGain
    dissolved := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du5180
