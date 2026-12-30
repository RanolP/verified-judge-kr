import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-12-14 선고 2007도7353 (부동산등기특별조치법위반·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2007-12-14_2007도7353.md` (sha256 `e590964c6c05f87c…`).
문장 대장: `docs/confisc48/ledger/2007도7353.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do7353

namespace I1

/-!
## 쟁점 2007도7353-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s15] 원문: "형법 제48조 제1항 제2호, 제2항에 의하여 이를 몰수하거나 추징할 수 없다"

**미증명** (rule_gap): 쟁점은 전매대금이 등기를 신청하지 않은 범죄행위로 취득한 것인가이다. 범죄행위로 인하여 취득한 것이라고 볼 수 없다는 구절(s15)에서 acquiredOtherwise를 받으면 다툰 결론을 전제로 받는 순환이다. 인정사실은 대금을 전매계약으로 받았다는 것뿐이고, 처벌되는 행위와 돈을 얻은 행위를 견주어 취득 원인을 정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "형법 제48조 제1항 제2호, 제2항에 의하여 피고인이 이 사건 전매계약에 의하여 공소외 2 주식회사로부터 받은 대금 상당액을 추징하였는바" -/
  f1 : w.basis = .code48
  /-- [s16] 원문: "피고인이 이 사건 전매계약에 의하여 공소외 2 주식회사로부터 받은 대금" -/
  f2 : w.flow = some .toDefendant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    flow := some .toDefendant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do7353
