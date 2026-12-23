import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2021-01-14 선고 2017도10815 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2021-01-14_2017도10815.md` (sha256 `73b81ab11f1198f7…`).
문장 대장: `docs/dui44/ledger/2017도10815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2017Do10815

namespace I1

/-!
## 쟁점 2017도10815-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "원심의 판단에 도로교통법상의 ‘운전’에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 대법원 판결문은 발진조작에 관한 법리(s8)와 '원심은 그 판시와 같은 이유로 무죄로 판단한 제1심판결을 유지하였다'는 문장만 적었다. 피고인이 차에 어떤 조작을 했는지(w.operation), 차가 애초부터 발진할 수 없는 상태였는지(w.unableToLaunch)를 말하는 인정사실 문장이 없어 ¬ Driving w의 전제가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2017. 3. 21. 법률 제14617호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 14617

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14617 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2017Do10815
