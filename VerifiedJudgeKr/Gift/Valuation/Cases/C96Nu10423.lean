import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1997-07-11 선고 96누10423 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-11_96누10423.md` (sha256 `5b7b79be0d2f8924…`).
문장 대장: `docs/inh60/ledger/96누10423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C96Nu10423

namespace I1

/-!
## 쟁점 96누10423-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심이 위 감정가액을 배척하고 이 사건 토지를 개별공시지가에 의하여 평가할 수밖에 없다고 판단한 것은 상속세법상의 시가에 관한 법리를 오해하여 심리를 미진한 위법으로 인한 것이라 할 것이어서"

**미증명** (court_undetermined): 대법원은 공법상 제한이 있는 토지의 감정은 그 제한을 고려해야 하고, 개인적 의뢰이거나 개별공시지가보다 현저히 낮다는 점만으로 감정가액의 객관성·합리성을 배척할 수 없다고 한 뒤, 원심이 법리를 오해해 심리를 다하지 않았다는 이유로 파기환송했다. 소급감정가액이 시가인지, 개별공시지가에 의한 평가가 적법한지에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "이 사건 토지의 상속개시 당시의 현황" -/
  f2 : w.cause = .inheritance ∧ w.asset = .land
  /-- [s7] 원문: "소외 한국감정원이 소급감정한 가액은 그 감정자체가 공적인 기관의 의뢰에 의한 것이 아니라 원고들이 이 사건 상속세부과처분이 있은 후 그 처분을 다투기 위한 목적으로 한 개인적인 의뢰에 의한 것이고" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.forFiling = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .land
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, forFiling := some false }] }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨rfl, rfl⟩, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C96Nu10423
