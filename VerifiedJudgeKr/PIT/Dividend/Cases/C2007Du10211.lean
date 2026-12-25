import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2009-06-11 선고 2007두10211 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-11_2007두10211.md` (sha256 `bd7b8f0128e28f16…`).
문장 대장: `docs/pit17/ledger/2007두10211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2007Du10211

namespace I1

/-!
## 쟁점 2007두10211-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s14] 원문: "위 무상주의 액면가액을 ‘소각 등에 의하여 감소된 주식을 취득하기 위하여 소요된 금액’에서 제외한 이 사건 처분이 적법하다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: land_clause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "토지의 재평가차액에 상당하는 재평가적립금을 자본에 전입함으로써 취득한" -/
  f1 : w.bonusSource = some .landRevaluation
  /-- [s14] 원문: "부분이 시행되기 전에 소외 주식회사가 토지의 재평가차액에 상당하는 재평가적립금을 자본에 전입함으로써 취득한 것" -/
  f2 : w.bonusBeforeLandClause = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 취득 당시에 의제배당의 대상에서 제외되었으므로" -/
  a1 : w.bonusExcludedThen

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BonusExcluded w := by
  exact Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .landRevaluation
    bonusBeforeLandClause := true
    bonusExcludedThen := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2007Du10211
