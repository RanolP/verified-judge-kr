import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-04-21 선고 94누6574 (특별소비세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-21_94누6574.md` (sha256 `2b70db4a7d4ab927…`).
문장 대장: `docs/nts15/ledger/94누6574.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu6574

namespace I1

/-!
## 쟁점 94누6574-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "법리오해의 위법이 있다고 볼 수 없다"

**미증명** (other): [순환-B] 회보·통보가 비과세 견해인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "같은 내용의 분석결과를 통보하였음을 알 수 있으나" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "특별소비세의 과세대상이 되지 아니한다는 것이 아니라 과세율표상의 제58류에 해당한다는 내용에 불과하므로" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누6574-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "비과세관행이 대외적으로 확립표명된 것이라고 볼 수 없다고 판단한 것은 정당하고"

**미증명** (other): [순환-B] 과세누락은 법리로 처리되나 세관의 회보·통보가 의사표시가 아니라는 부분은 결론을 되풀이하는 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고등이 수년간 원고들이 수입한 이 사건 과세물품에 대하여 특별소비세를 부과하지 아니하였다는" -/
  f1 : w.practiceGrounds = [.nonTaxation, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "비과세관행이 대외적으로 확립표명된 것이라고 볼 수도 없다" -/
  a1 : ¬ w.showsIntent .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation, .other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C94Nu6574
