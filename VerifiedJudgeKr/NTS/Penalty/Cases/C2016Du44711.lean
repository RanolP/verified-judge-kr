import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2016-10-27 선고 2016두44711 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두44711.md` (sha256 `038fff853094a962…`).
문장 대장: `docs/nts48/ledger/2016두44711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2016Du44711

namespace I2

/-!
## 쟁점 2016두44711-2 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s17] 원문: "이 사건 대법원판결이 선고되기 전까지는 그 의무해태를 탓할 수 없는 정당한 사유가 있다고 봄이 상당하다"

**미증명** (rule_gap): 다툼: 2010두2395 판결 전에 수탁자가 신고·납부하지 않은 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 견해 대립 판단(s17)은 옮겼으나, 법리(s15)는 그로 인해 알지 못한 것이 무리가 아니어야 한다고 하고 그 판단은 여러 사정을 종합한 결론 자체다. 결론은 위 대법원판결 선고 전까지의 부분에 관한 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 취득세 등을 신고·납부하지 아니하였다고 하더라도" -/
  f1 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "토지의 지목 변경으로 인한 취득세의 납세의무자에 관하여 세법해석상 견해의 대립이 있었던 점" -/
  a1 : w.viewConflict

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    viewConflict := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2016Du44711
