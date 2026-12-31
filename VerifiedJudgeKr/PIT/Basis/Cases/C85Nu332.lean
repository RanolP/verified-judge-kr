import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-11-26 선고 85누332 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_85누332.md` (sha256 `fdd8d7010e0d8fc5…`).
문장 대장: `docs/pit96/ledger/85누332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu332

namespace I2

/-!
## 쟁점 85누332-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "일부 부동산소개업자들이 사용하고 있는 전산자표에 나타난 가액을 주택청약예금증서의 양도에 관한 기준시가로 삼을 수는 없고 오히려 위 인정의 양도대금 금 5,500,000원을 양도가액으로 보아야 한다고 판시하고 있는바, 원심의 증거취사와 사실인정 및 그 판단의 과정을 검토해보니 원심의 위 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: subscription_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "주택청약예금통장을 1982.5.6 프레미엄 500,000원을 붙여 5,500,000원에 그의 사위인 소외인에게 양도함에 있어" -/
  f1 : w.transferDate = some 19820506
  /-- [s9] 원문: "일부 부동산소개업자들이 사용하고 있는 전산자표에 나타난 가액" -/
  f2 : w.stdSource = some .privateList
  /-- [s9] 원문: "원고가 액면 금 5,000,000원짜리 주택청약예금통장을" -/
  f3 : w.asset = .housingSubscription
  /-- [s9] 원문: "프레미엄 500,000원을 붙여 5,500,000원에 그의 사위인 소외인에게 양도함에 있어" -/
  f4 : w.transferPrice = some 5500000

theorem holding (w : World) (hf : Findings w) : NotStdValue w ∧ SaleByActual w := by
  have hO : OldActualEra w := by simp [OldActualEra, LawLacks, Lacks, hf.f1]
  exact ⟨⟨hO, Or.inr (Or.inr hf.f3), _, hf.f2, by decide, by decide⟩, hO, _, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19820506
    stdSource := some .privateList
    asset := .housingSubscription
    transferPrice := some 5500000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C85Nu332
