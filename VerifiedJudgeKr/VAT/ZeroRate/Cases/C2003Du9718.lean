import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2006-09-08 선고 2003두9718 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2003두9718.md` (sha256 `262a9d6b83627c56…`).
원심: 대전고등법원 2003-07-24 선고 2002누1661, precedent-kr `세무/하급심/대전고등법원_2003-07-24_2002누1661.md` (sha256 `32cb4c6ab8d78d6d…`).
문장 대장: `docs/vat21/ledger/2003두9718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2003Du9718

namespace I3

/-!
## 쟁점 2003두9718-3 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s19] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대전고등법원 2003-07-24 선고 2002누1661 · a19] 원문: "농협·축협을 통하여 공급한 배합사료 매출액"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 대법원은 이 부분 상고를 기각했고(s19) 피고의 상고이유는 영세율 신고불성실 가산세의 법리였다. -/
  f1 : w.farmSupply = some .compoundFeed
  /-- [원심 대전고등법원 2003-07-24 선고 2002누1661 · a46] 원문: "축산업자들인 거래상대방과 계속적으로 사료거래를 하여 오면서"
  상급심에서 파기·배척되지 않음: 원심 인정사실이고, 대법원도 원고의 거래상대방이 모두 축산업자들이라고 옮겼다(s15). 파기된 것은 세금계산서 부실기재 부분의 법리다. -/
  f2 : w.buyerLivestock = some true
  /-- [원심 대전고등법원 2003-07-24 선고 2002누1661 · a19] 원문: "1997년부터 1999년까지 농협·축협을 통하여 공급한"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했다. 대법원은 이 부분 상고를 기각했고(s19) 피고의 상고이유는 영세율 신고불성실 가산세의 법리였다. -/
  f3 : w.supplyYear = some 1997

theorem holding (w : World) (hf : Findings w) : SpecialZeroRated w := by
  exact ⟨hf.f1, hf.f2, 1997, hf.f3, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    farmSupply := some .compoundFeed
    buyerLivestock := some true
    supplyYear := some 1997 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.ZeroRate.Cases.C2003Du9718
