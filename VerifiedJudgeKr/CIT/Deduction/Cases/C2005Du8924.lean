import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2007-10-25 선고 2005두8924 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-25_2005두8924.md` (sha256 `5adbad762bf2566a…`).
문장 대장: `docs/cit19/ledger/2005두8924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du8924

namespace I1

/-!
## 쟁점 2005두8924-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "원심이 같은 취지에서 이 사건 주가지수선물매각대금이 구 법인세법 시행령 제40조 소정의 유가증권매각대금에 포함되지 아니한다고 판단한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: index_futures
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주가지수선물매각대금" -/
  f1 : w.indexFutures = true

theorem holding (w : World) (hf : Findings w) : OutsideRevenueBase w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    indexFutures := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2005두8924-3 — 보정용

법원의 결론: 손금에 산입한다
[s20] 원문: "원심이 같은 취지에서 동원증권이 채권을 매입한 당일에 동일한 가격으로 매각한 거래는 자기매매에 의한 거래로 보아 이와 같은 채권매각대금이 구 법인세법 시행령 제40조 제1항에서 정한 유가증권매각대금에 해당한다고 판단한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: securities_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "동원증권이 채권을 매입한 당일에 동일한 가격으로 매각한 거래" -/
  f1 : w.securitiesSale = true

theorem holding (w : World) (hf : Findings w) : InRevenueBase w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    securitiesSale := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2005두8924-4 — 보정용

법원의 결론: 손금에 산입한다
[s23] 원문: "접대비에 포함시켜서는 아니된다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (other): 다툼은 자문수수료가 판매부대비용인가 접대비인가 하나다. '판매부대비용'이라는 말을 받으면 결론을 되풀이하고, 지출 목적에 관한 인정(친목 도모가 아니라는 등)은 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "동원증권에게 거래수수료 수입을 올려준 것" -/
  f1 : w.toBusinessContacts = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Deduction.Cases.C2005Du8924
