import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2026-01-08 선고 2022두31112 (법인(원천)세징수처분취소[외국투자가가 감면결정 이후 추가로 취득한 지분에서 생기는 배당금이 감면의 대상인지 등이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-08_2022두31112.md` (sha256 `eb6a3f25f1c1320f…`).
문장 대장: `docs/pit127/ledger/2022두31112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2022Du31112

namespace I1

/-!
## 쟁점 2022두31112-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s17] 원문: "이러한 원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: fdi_decision
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고 설립 당시 취득한 원고 지분 65%에 대하여 조세감면결정을 받은" -/
  f1 : w.exemptionDecidedPct = some 65
  /-- [s16] 원문: "추가로 내국투자가로부터 취득한 나머지 원고 지분 35%" -/
  f2 : w.laterAcquiredFromDomesticPct = some 35
  /-- [s16] 원문: "조세감면결정을 별도로 받지 않았으므로" -/
  f3 : w.separateDecisionForLater = some false

theorem holding (w : World) (hf : Findings w) : LaterSharesNotExempt w := by
  exact ⟨⟨65, hf.f1⟩, ⟨35, hf.f2⟩, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exemptionDecidedPct := some 65
    laterAcquiredFromDomesticPct := some 35
    separateDecisionForLater := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022두31112-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s24] 원문: "이러한 원심의 판단은 정당하다"

**미증명** (no_facts): 빠진 사실: 감면 후 과세분 배당금, 배당금 총액, 국내 세율을 적용한 세액과 제한세율 10%를 적용한 세액의 금액. 판결은 산식(시행령 제116조의2 제13항)만 적고 금액을 적지 않아 처분 세액이 그 산식에 맞는지 계산할 수 없다. 산식을 정의로 옮긴 규칙만으로는 공허해 두지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2022두31112-3 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s28] 원문: "가산세 면제의 정당한 사유에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 쟁점은 가산세를 면할 정당한 사유가 있는지다. 그 판단이 곧 다툼이고 판결에 사정이 적혀 있지 않다.
-/

end I3

end VJK.PIT.Withholding.Cases.C2022Du31112
