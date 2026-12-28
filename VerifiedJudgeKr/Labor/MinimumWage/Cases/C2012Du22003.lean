import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2015-02-26 선고 2012두22003 (노동쟁의중재재정재심결정취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-02-26_2012두22003.md` (sha256 `2f40b93e18f737f1…`).
문장 대장: `docs/minwage6/ledger/2012두22003.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2012Du22003

namespace I1

/-!
## 쟁점 2012두22003-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s14] 원문: "최저임금에 산입시킬 수 없는 ‘근로자의 생활 보조와 복리후생을 위하여 지급하는 임금’에 해당한다고 판단하였다"

**미증명** (other): 순환: 다툰 점이 부가가치세 경감세액을 ‘생활 보조와 복리후생을 위하여 지급하는 임금’으로 분류할 수 있는지 그 자체다. w.item의 nature를 welfareCash로 적으면 규칙(treatTaxi)이 곧바로 산입 제외를 내므로 결론을 전제로 넣는 것이 된다. 분류의 근거는 조세특례제한법의 내용·입법연혁·취지에 관한 해석이어서 임금 항목의 어휘로 옮길 사실도 아니다. 사업장 지역과 근로 기간도 판결문에 없어 특례조항 적용(TaxiRule)도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "일반택시 운수종사자에게 현금으로 지급되는 부가가치세 경감세액" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2012Du22003
