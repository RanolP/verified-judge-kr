import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2013-02-15 선고 2012두7400 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-15_2012두7400.md` (sha256 `7752839b9680ceab…`).
문장 대장: `docs/pit94/ledger/2012두7400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2012Du7400

namespace I1

/-!
## 쟁점 2012두7400-1 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s12] 원문: "법령을 잘못 적용함으로써 판결에 영향을 미친 위법은 없다"

**미증명** (no_facts): 원고의 지분율이 3% 이상이었다는 인정사실 문장이 없다(법원은 3% 기준을 적용한 것이 맞다고만 했다). 그 전 주식의 상장 구분 문장도 없다. 적용할 지분율 기준이 3%라는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 2005. 8. 5. 전에 양도한 주식" -/
  f1 : w.transferredBefore = some 20050805
  /-- [s12] 원문: "원고가 2005. 8. 5. 전에 양도한 주식" -/
  f2 : w.asset = some .shares
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제4조 제1항 제3호" -/
  f3 : w.lawBefore = some 7837

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Threshold w 30 := by
  exact Or.inl ⟨rfl, ⟨7837, hf.f3, by omega, by omega⟩, 20050805, hf.f1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredBefore := some 20050805
    asset := some .shares
    lawBefore := some 7837 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두7400-2 — 보정용

법원의 결론: 결론을 내지 않았다(파기환송 등)
[s15] 원문: "개정후 시행령 제157조 제4항 제1호에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 법원은 5% 기준을 적용해야 한다고만 하고 원고가 5% 이상이었는지는 판단하지 않고 파기환송했다. 적용할 기준이 5%라는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 2005. 8. 5. 이후에 양도한 주식" -/
  f1 : w.transferredFrom = some 20050805
  /-- [s14] 원문: "위 주식은 코스닥등록법인의 주식인 이상" -/
  f2 : w.listing = some .kosdaq
  /-- [s14] 원문: "위 주식은 코스닥등록법인의 주식인 이상" -/
  f3 : w.asset = some .shares
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제4조 제1항 제3호" -/
  f4 : w.lawBefore = some 7837

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Threshold w 50 := by
  exact Or.inr (Or.inr (Or.inr (Or.inr
    ⟨rfl, hf.f2, ⟨7837, hf.f4, by omega, by omega⟩, 20050805, hf.f1, by decide⟩)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredFrom := some 20050805
    listing := some .kosdaq
    asset := some .shares
    lawBefore := some 7837 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012두7400-3 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s20] 원문: "이러한 원심의 판단에 상고이유의 주장과 같이 조세법률주의를 위반하거나 개정전 시행령 제157조 제4항 제1호에 관한 법리를 오해한 위법이 없다"

**미증명** (no_facts): 원고가 사업연도 중 3% 이상을 보유하게 되었다는 인정사실 문장이 없다. s20은 "…해당하게 된 경우에는"이라는 원심 판단 취지(일반 명제)만 적는다.
-/

end I3

end VJK.PIT.CapitalAsset.Cases.C2012Du7400
