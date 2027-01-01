import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1992-09-14 선고 92재누14 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-09-14_92재누14.md` (sha256 `2bb7e5e333a03033…`).
문장 대장: `docs/stateprop72/ledger/92재누14.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C92JaeNu14

namespace I1

/-!
## 쟁점 92재누14-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s11] 원문: "이를 계속 점유사용한 경우에는 그 적용이 없다고 보아야 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: expired_not_covered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s11] 원문: "원고가 1980년 경에 이 사건 토지를 피고로부터 공유수면관리법에 의하여 점용허가를 얻어 적법하게 점유를 개시하여 그 후 1987.12.31.까지 3회에 걸쳐 계속 점용허가를 연장해 오다가, 피고가 1988.1.25.에 이르러 이 사건 토지가 용도폐지 대상토지라는 이유로 점용허가의 연장을 거절함으로써 그 허가를 받지 못한 상태에서 이를 계속 점유사용한" -/
  f2 : w.permit = some .expired
  /-- [s11] 원문: "국유재산법 제51조 제1항은 이 법 또는 다른 법률에 의하여 국유재산의 대부 또는 사용·수익허가 등을 받지 아니하고 국유재산을 점유하거나 이를 사용·수익한 자에 대하여는 대통령령이 정하는 바에 의하여 당해 재산에 대한 대부료 또는 사용료의 100분의 120에 상당하는 변상금을 징수한다고 규정하고 있는바" -/
  f3 : w.expiryClause = some false
  /-- [s11] 원문: "이를 계속 점유사용한" -/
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

end VJK.Property.StateUse.Cases.C92JaeNu14
