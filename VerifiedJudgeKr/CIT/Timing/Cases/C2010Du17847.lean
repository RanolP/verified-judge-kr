import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2013-04-11 선고 2010두17847 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-11_2010두17847.md` (sha256 `456026764df500fa…`).
문장 대장: `docs/cit40/ledger/2010두17847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2010Du17847

namespace I1

/-!
## 쟁점 2010두17847-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s13] 원문: "2002 사업연도의 손금에 산입되어야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: realEstateCost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 중 실제 지급하지 아니한 금액을 20억 원으로 보아 이를 손금불산입" -/
  f1 : w.disp = false
  /-- [s10] 원문: "이 사건 토지의 매매대금 121억 원을 이 사건 토지 등에 신축한 상가건물의 분양수익에 대한 손금으로 계상" -/
  f2 : w.saleCost = some .realEstatePrice
  /-- [s13] 원문: "이 사건 분양수익이 익금에 산입된 2002 사업연도" -/
  f3 : w.saleRevenueIn = some true
  /-- [s10] 원문: "이 사건 토지를 121억 원(= 계약금 18억 5,000만 원 + 잔금 102억 5,000만 원)에 매수하는 계약을 체결" -/
  f4 : w.priceFixed = some 12100000000

theorem holding (w : World) (hf : Findings w) : StruckX w := by
  exact Or.inr ⟨hf.f1, Or.inr (.realEstateCost hf.f2 hf.f3 ⟨_, hf.f4⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    saleCost := some .realEstatePrice
    saleRevenueIn := some true
    priceFixed := some 12100000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두17847-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s12] 원문: "2002 사업연도의 손금으로 볼 수는 없다"

**미증명** (rule_gap): 13억 원 채무 존부는 사실인정 문제이고, 공제된 계약금의 손금 시기(수익비용대응)를 담은 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "계약금 18억 5,000만 원만 지급한 채" -/
  f1 : w.item = .cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2010Du17847
