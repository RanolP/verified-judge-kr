import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2016-10-27 선고 2016두39726 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두39726.md` (sha256 `dad478febe39b632…`).
문장 대장: `docs/gift38/ledger/2016두39726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2016Du39726

namespace I2

/-!
## 쟁점 2016두39726-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s20] 원문: "유상으로 취득한 경우’에 해당하고"

이 판결이 스스로 세운 법리로 증명함: labor_is_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "구 상증세법 제41조의3 제1항의 ‘유상으로 취득한 경우’에 해당하고, 같은 조 제2항 전단이 정한 정산기준일로서" -/
  f1 : w.basis = some .listing
  /-- [s10] 원문: "웅진에너지 경영성과에 대한 보상으로 웅진에너지의 비상장주식 76,000주(이하 ‘이 사건 주식’이라 한다)를 지급한 사실" -/
  f2 : w.acqFor = some .labor

theorem holding (w : World) (hf : Findings w) : PaidAcquisition w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    acqFor := some .labor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2016Du39726
