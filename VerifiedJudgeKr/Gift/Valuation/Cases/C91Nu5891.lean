import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-11-26 선고 91누5891 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-26_91누5891.md` (sha256 `5dc922a19ac52433…`).
문장 대장: `docs/inh60/ledger/91누5891.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu5891

namespace I1

/-!
## 쟁점 91누5891-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "위와 같은 취지로 판단한 원심판결은 정당하고 거기에 소론과 같이 증여재산의 가액평가에 관한 법리를 오해하거나 증거판단을 그르쳐 판결에 영향을 미친 위법이 있다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: pledge_gone_day_before
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "수증자인 원고 앞으로 증여를 원인으로 한 소유권이전등기가 경료되기 바로 전일에" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "소유권이전등기가 경료되기 바로 전일에 피담보채무의 변제를 원인으로 말소된 경우" -/
  f3 : w.pledge = some (.goneBefore 1)

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → PledgedProperty w := by
  intro hs
  have ho : OldLaw w := by simp [OldLaw, hf.f1]
  exact ⟨Or.inl ho, _, hf.f3, ho, hf.f2, Or.inr ⟨rfl, hs⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    pledge := some (.goneBefore 1) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu5891
