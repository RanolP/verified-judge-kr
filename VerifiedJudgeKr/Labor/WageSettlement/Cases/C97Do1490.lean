import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1997-09-30 선고 97도1490 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1997-09-30_97도1490.md` (sha256 `3440946db5b3fb1d…`).
문장 대장: `docs/wage36/ledger/97도1490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C97Do1490

namespace I1

/-!
## 쟁점 97도1490-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s12] 원문: "피고인을 유죄로 판단한 원심의 조치를 수긍할 수 있고"

**미증명** (no_facts): 판결문은 책임조각 사유(최선의 노력)가 인정되지 않는다는 판단만 적었다. 피고인의 지위(사용자), 근로자성, 퇴직 사실과 퇴직일, 지급의무, 14일 이내 미지급을 인정한 구절이 없어 Offense w를 끌어낼 수 없다. 책임조각 불해당(¬ Excused w)은 판단 전제 하나를 되풀이하는 것이어서(rules_notes.md) 부분 증명으로 두지 않았다(검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인이 퇴직금 등의 지급을 위하여 최선의 노력을 다한 것으로 인정되지 아니하므로" -/
  a1 : ¬ w.bestEfforts

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C97Do1490
