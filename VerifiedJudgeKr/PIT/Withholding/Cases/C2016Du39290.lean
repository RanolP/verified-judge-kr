import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2016-09-08 선고 2016두39290 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-08_2016두39290.md` (sha256 `29d8a1042271939e…`).
원심: 서울고등법원 2016-04-20 선고 2014누71339, precedent-kr `세무/하급심/서울고등법원_2016-04-20_2014누71339.md` (sha256 `cd21b7a75a9d0959…`).
문장 대장: `docs/pit127/ledger/2016두39290.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du39290

namespace I1

/-!
## 쟁점 2016두39290-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "이 사건 처분이 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: gift_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "국내사업장이 없는 룩셈부르크 법인이 증여받은 내국법인 발행 주식을 양도함으로써 발생하는 양도소득금액을 계산하면서" -/
  f1 : w.giftedSharesSold = true
  /-- [원심 서울고등법원 2016-04-20 선고 2014누71339 · a17] 원문: "2011. 1. 31. 그 대금을 지급한 후, 같은 날 DIS가 이 사건 주식의 양도로 얻은 이익"
  상급심에서 파기·배척되지 않음: 원심의 처분 경위(a29 다툼 없는 사실 등)이고, 상고이유는 조약과 시행령의 해석만 다투었으며 대법원은 상고를 기각했다(s5, s15). -/
  f2 : w.stockSoldOn = some 20110131
  /-- [원심 서울고등법원 2016-04-20 선고 2014누71339 · a74] 원문: "한·룩 조세조약에 따라 DIS의 수증소득에 대하여 과세가 면제된 경우이므로"
  상급심에서 파기·배척되지 않음: 원심의 처분 경위(a29 다툼 없는 사실 등)이고, 상고이유는 조약과 시행령의 해석만 다투었으며 대법원은 상고를 기각했다(s5, s15). 수증소득에 법인세를 내지 않은 것은 다툼이 없고(a26, a68), 다툰 것은 그런 경우도 "과세된 경우"인지다. -/
  f3 : w.giftIncomeTax = some .exemptByTreaty

theorem holding (w : World) (hf : Findings w) : DonorCostBasis w := by
  exact ⟨hf.f1, ⟨_, hf.f2, by decide⟩, _, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    giftedSharesSold := true
    stockSoldOn := some 20110131
    giftIncomeTax := some .exemptByTreaty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2016Du39290
