import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2004-07-09 선고 2004도2551 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2004-07-09_2004도2551.md` (sha256 `bab47a6525368399…`).
문장 대장: `docs/traffic3/ledger/2004도2551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2004Do2551

namespace I1

/-!
## 쟁점 2004도2551-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s19] 원문: "교통사고처리특례법 제4조 제1항에 정하여진 피보험자동차의 운전자에 해당하지 아니한다고 판단한 것은 적절하지 아니하지만 그 결론에 있어서는 옳고"

**미증명** (no_facts): 판결문에는 이 사건 차가 어떤 보험에 가입되어 있었는지, 피고인이 누구이고 어떤 경위로 운전했는지를 인정한 문장이 없다(원심의 인정은 '그 판시와 같은 이유로'라고만 적혀 있고, 26세 이상 가족운전자 한정운전 특약 보험은 일반 법리 문장 s14~s17에만 나온다). 그래서 w.policies를 정할 수 없다. 남는 것은 '피고인은 제4조 제1항의 운전자에 해당하지 아니한다'는 판단 구절(s18~s19)뿐인데, 이것은 결론 자체이므로 판단 전제(¬ w.art4Policy p)로 받아 ¬ Insured w를 증명하면 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.raised = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2004Do2551
