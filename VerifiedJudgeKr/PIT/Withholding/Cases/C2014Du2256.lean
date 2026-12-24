import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2017-12-22 선고 2014두2256 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2014두2256.md` (sha256 `a85c0e9ebb666e93…`).
문장 대장: `docs/pit127/ledger/2014두2256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2014Du2256

namespace I3

/-!
## 쟁점 2014두2256-3 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s54] 원문: "이 사건 가산세 부과처분이 적법하다고 본 원심의 판단은 결과적으로 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2008 사업연도 법인세 신고를 하면서" -/
  f1 : w.sellerIsDomesticCorp = true
  /-- [s38] 원문: "구 소득세법 제16조 제2호에서 정한 내국법인이 발행한 채권에 해당하는 이상" -/
  f2 : w.bondIssuedByDomesticCorp = true
  /-- [s19] 원문: "원고는 2008. 3. 14. 이 사건 전환사채를 디아이 등에게 260,969,000원에 매도하였고" -/
  f3 : w.soldBondDuringInterestPeriod = true

theorem holding (w : World) (hf : Findings w) : SellerMustWithhold w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sellerIsDomesticCorp := true
    bondIssuedByDomesticCorp := true
    soldBondDuringInterestPeriod := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C2014Du2256
