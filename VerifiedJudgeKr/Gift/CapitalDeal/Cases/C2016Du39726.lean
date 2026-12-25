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

**미증명** (rule_gap): 근로 대가로 받은 주식이 "유상 취득"인지와 할증률 판정 기준일(정산기준일)의 해석 쟁점이다. 근로 대가 취득 사실에서 유상취득을 말하는 것은 법리를 되풀이할 뿐이고, 할증률 요건은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2008. 12. 2. 이사회 결의를 거쳐 원고에게 웅진에너지 경영성과에 대한 보상으로 웅진에너지의 비상장주식 76,000주" -/
  f1 : w.basis = some .listing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2016Du39726
