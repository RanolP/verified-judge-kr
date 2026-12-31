import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2013-03-28 선고 2012다203461 (추심금)

원문: precedent-kr `민사/대법원/대법원_2013-03-28_2012다203461.md` (sha256 `472d12c1f3de7b05…`).
문장 대장: `docs/seiz246/ledger/2012다203461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2012Da203461

namespace I1

/-!
## 쟁점 2012다203461-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s10] 원문: "전승지원금채권은 성질상 양도가 금지된 것으로서 강제집행의 대상이 될 수 없는 채권이라 할 것임에도"

**미증명** (rule_gap): 규칙의 subsidy 조항은 근거 법령이 용도 밖의 사용을 금지할 것을 요구하는데 이 사건에는 그런 규정이 없다. 이 판결의 법리(s9)는 전승지원금이 목적·성질상 국가 등과 보유자 사이에서만 수수·결제되어야 하는 돈이라는 것이고, 그 평가가 다툰 핵심이다. 특정 지위의 사람에게 경비 명목으로만 준다는 사실에서 바로 압류금지를 끌어내는 규칙은 법리보다 넓고, 평가를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "국가나 지방자치단체가 중요무형문화재 보유자에게만 지급하는 금원" -/
  f1 : w.kind = some .subsidy

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .subsidy }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2012Da203461
