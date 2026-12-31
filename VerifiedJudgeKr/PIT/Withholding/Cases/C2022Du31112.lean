import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2026-01-08 선고 2022두31112 (법인(원천)세징수처분취소[외국투자가가 감면결정 이후 추가로 취득한 지분에서 생기는 배당금이 감면의 대상인지 등이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-08_2022두31112.md` (sha256 `eb6a3f25f1c1320f…`).
원심: 수원고등법원 2021-12-17 선고 2020누15129, precedent-kr `세무/하급심/수원고등법원_2021-12-17_2020누15129.md` (sha256 `5ee9132c25d04106…`).
제1심: 수원지방법원 2020-10-22 선고 2020구합62380, precedent-kr `세무/하급심/수원지방법원_2020-10-22_2020구합62380.md` (sha256 `fc9b030b62437584…`).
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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고 설립 당시 취득한 원고 지분 65%에 대하여 조세감면결정을 받은" -/
  f1 : w.exemptionDecidedPct = some 65
  /-- [제1심 수원지방법원 2020-10-22 선고 2020구합62380 · b13] 원문: "원고는 2013. 7. 24. 1인 주주인 △△△ AB에게 2007 사업연도에 발생한 잉여금 245,896,255원을 배당금으로 지급하고"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 처분 경위를 그대로 인용했고(a14), 대법원은 세액 산정 방법의 법리만 판단해 상고를 기각했다(s5, s24, s25). -/
  f2 : w.dividendPaidOn = some 20130724
  /-- [제1심 수원지방법원 2020-10-22 선고 2020구합62380 · b15] 원문: "추가 취득지분에 지급한 배당금에 대해서는 한·스웨덴 조세조약상 배당에 대한 제한세율을 적용하였다"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 처분 경위를 그대로 인용했고(a14), 대법원은 세액 산정 방법의 법리만 판단해 상고를 기각했다(s5, s24, s25). 스웨덴 법인인 투자가에게 제한세율이 적용되는 것은 원고와 과세관청이 같이 전제했고, 다툰 것은 곱하는 대상이다. -/
  f3 : w.treatyRateInvestor = true
  /-- [제1심 수원지방법원 2020-10-22 선고 2020구합62380 · b11] 원문: "2001 사업연도부터 2007사업연도까지는 100%, 2008사업연도부터 2010사업연도까지는 50%의 법인세를 감면하는 것으로 법인세를 신고하였다"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 처분 경위를 그대로 인용했고(a14), 대법원은 세액 산정 방법의 법리만 판단해 상고를 기각했다(s5, s24, s25). -/
  f4 : w.reliefTakenFrom = some 2001
  /-- [제1심 수원지방법원 2020-10-22 선고 2020구합62380 · b17] 원문: "각 귀속년도별 이 사건 배당금 금액 전부에 제한세율을 곱한 금액과, 이 사건 배당금에서 100% 또는 50% 감면을 적용한 후 원천징수세율을 곱한 금액을 비교하여 둘 중 낮은 금액인"
  상급심에서 파기·배척되지 않음: 과세관청이 처분의 세액을 셈한 방식이다(b18 이에 따라 이 사건 처분). 원심이 제1심의 처분 경위를 그대로 인용했고(a14), 대법원은 세액 산정 방법의 법리만 판단해 상고를 기각했다(s5, s24, s25). -/
  f5 : w.reliefMethod = some .lesserOfWhole

theorem holding (w : World) (hf : Findings w) : CombinedReliefTax w := by
  exact ⟨⟨_, hf.f1⟩, hf.f3, ⟨_, hf.f4, by decide⟩, ⟨_, hf.f2, by decide⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exemptionDecidedPct := some 65
    dividendPaidOn := some 20130724
    treatyRateInvestor := true
    reliefTakenFrom := some 2001
    reliefMethod := some .lesserOfWhole }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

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
