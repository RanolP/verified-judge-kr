import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1993-07-13 선고 92도2089 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1993-07-13_92도2089.md` (sha256 `4bec7a24e4fb1ebd…`).
문장 대장: `docs/wage36/ledger/92도2089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C92Do2089

namespace I1

/-!
## 쟁점 92도2089-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s12] 원문: "원심의 위와 같은 인정판단은 앞서 본 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 책임조각(Excused)에는 불가피한 사정(impossible)과 함께 사용자가 지급을 위하여 최선의 노력을 다했다는 판단(bestEfforts)이 있어야 한다. 판결문에는 원심이 '임금 및 퇴직금의 체불 없이 인원감축, 경영축소 등 갱생을 위하여 노력하였는데'라고 인정했다는 구절과 원심 판단이 '앞서 본 법리에 따른 것으로 정당'하다는 구절이 있을 뿐, 퇴직금 지급을 위하여 최선의 노력을 다했다고 말하는 구절은 없다. '갱생을 위하여 노력하였다'는 '모든 성의와 노력을 다했다'보다 약한 말이라 bestEfforts로 옮기지 않았다(검토에서도 같게 보았다: 노력의 대상이 퇴직금 지급이 아니라 회사 갱생이고 '최선'이라는 말도 없다). 불가피한 사정이 있었다는 판단만 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "도저히 퇴직금을 기일 내에 지급할 수 없었던 불가피한 사정이 있었던 때문이라고 할 것이므로" -/
  a1 : w.impossible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa
    impossible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C92Do2089
