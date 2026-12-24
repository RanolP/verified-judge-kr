import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1999-08-20 선고 99두3515 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-08-20_99두3515.md` (sha256 `efc8814e93cbdad3…`).
문장 대장: `docs/nts48/ledger/99두3515.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C99Du3515

namespace I2

/-!
## 쟁점 99두3515-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s16] 원문: "정당한 사유가 없다고 판단한 조치는 결론적으로 정당하고"

**미증명** (rule_gap): 다툼: 대법원과 다른 국세심판소 결정을 믿은 것이 정당한 사유인가(견해 대립). 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. s14는 사안 적용이고, 대법원 판례가 있으면 견해 대립이 없다는 일반 법리나 견해 대립이 없었다는 문장은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 부가가치세의 신고·납부의무 등을 해태하게 되었다" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C99Du3515
