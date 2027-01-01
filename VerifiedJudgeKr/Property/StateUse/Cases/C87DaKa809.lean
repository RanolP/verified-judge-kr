import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1987-09-08 선고 87다카809 (가옥명도,유익비청구)

원문: precedent-kr `민사/대법원/대법원_1987-09-08_87다카809.md` (sha256 `98256f731e69d66e…`).
문장 대장: `docs/stateprop72/ledger/87다카809.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C87DaKa809

namespace I1

/-!
## 쟁점 87다카809-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s11] 원문: "이를 계속 점유사용한 경우에는 그 적용이 없다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: expired_not_covered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s11] 원문: "당초에는 원심판시의 각 건물을 원고로부터 대부받거나 유상사용허가를 받아 점유사용하였으나 그 계약기간이 만료된 후 새로운 계약을 체결함이 없이 이를 계속 점유사용한" -/
  f2 : w.permit = some .expired
  /-- [s11] 원문: "국유재산법 제51조 제1항에서 법률에 의한 대부 또는 사용수익허가 등을 받지 아니하고 국유재산을 점유하거나 사용수익한 자에 대하여 대부료 또는 사용료의 120/100에 상당하는 변상금을 징수하도록 규정하고 있는" -/
  f3 : w.expiryClause = some false
  /-- [s11] 원문: "각 건물을 원고로부터 대부받거나 유상사용허가를 받아 점유사용하였으나" -/
  f4 : w.use = some .direct

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  exact not_liable_of_expired_old w hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permit := some .expired
    expiryClause := some false
    use := some .direct }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C87DaKa809
