import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2024-07-25 선고 2022두51031 (법인세등부과처분취소[국내사업장을 가진 외국법인이 국내 및 국외에 걸쳐 선박에 의한 국제운송업을 영위하면서 발생한 소득의 법인세 과세대상 해당 여부와 과세표준 증명책임 등이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-07-25_2022두51031.md` (sha256 `62fad68b8ca35509…`).
문장 대장: `docs/cit93/ledger/2022두51031.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2022Du51031

namespace I1

/-!
## 쟁점 2022두51031-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s35] 원문: "원심판단에는 구 법인세법 제91조 제1항, 제93조의 국내원천소득의 구분"

이 판결이 스스로 세운 법리로 증명함: shipping_not_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고는 2006 사업연도에 국내뿐만 아니라 국외에서도 선박으로 화물을 운송하는 사업을 영위" -/
  f1 : w.shipsForeignCargo = true
  /-- [s28] 원문: "과세관청의 아무런 주장·증명이 없는 이상" -/
  f2 : w.allDomesticProven = false
  /-- [s20] 원문: "구 법인세법 제93조 제11호 (차)목의 국내원천 기타소득에 해당한다는 취지로" -/
  f3 : w.asserted = .other
  /-- [s20] 원문: "매출수익이 원고가 영위하는 자동차해상운송사업 등에서 발생한 사실을 인정한" -/
  f4 : w.shippingIncome = true

theorem holding (w : World) (hf : Findings w) : ¬ ShippingAllSource w := by
  rintro ⟨_, h | h⟩
  · simp [TransportSource, hf.f1, hf.f2] at h
  · exact h.1 (Or.inr (Or.inr hf.f4))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .other
    shipsForeignCargo := true
    shippingIncome := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2022Du51031
