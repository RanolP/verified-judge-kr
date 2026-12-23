import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2016-10-27 선고 2016두39726 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두39726.md` (sha256 `dad478febe39b632…`).
문장 대장: `docs/inh60/ledger/2016두39726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2016Du39726

namespace I3

/-!
## 쟁점 2016두39726-3 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s20] 원문: "피고가 원고의 증여이익을 계산하면서 구 상증세법 제63조 제3항에 따른 할증률을 적용한 것을 적법하다고 판단한 것은 정당하다"

**미증명** (rule_gap): 쟁점은 법 제41조의3(주식의 상장 등에 따른 이익의 증여)을 적용할 때 법 제63조 제3항 괄호(결손금 법인의 할증 제외)를 판정하는 기준시점이 정산기준일인지다. 규칙은 법 제63조의 산식과 할증, 법 제41조의3을 옮기지 않았고 w.suppApplied(판단 전제)로만 받는다. 그런데 할증률 적용이 적법하다는 판단을 말하는 구절은 결론 문장(s20)뿐이어서 w.suppApplied를 전제로 받으면 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제41조의3 제1항, 제2항, 제60조 제1항, 제63조 제1항 제1호 (가)목, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s20] 원문: "이 사건 주식의 상장일부터 3월이 되는 날인 2010. 9. 30." -/
  f2 : w.asset = .listedShare
  /-- [s20] 원문: "피고가 원고의 증여이익을 계산하면서 구 상증세법 제63조 제3항에 따른 할증률을 적용한 것" -/
  f3 : w.method = .supplementary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DeemedMarket w := by
  refine ⟨?_, hf.f2⟩
  simp [NewLaw, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2016Du39726
