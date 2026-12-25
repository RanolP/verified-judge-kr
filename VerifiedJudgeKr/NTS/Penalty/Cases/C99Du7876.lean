import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2001-01-30 선고 99두7876 (부가가치세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2001-01-30_99두7876.md` (sha256 `0817622d8f5e3fe5…`).
문장 대장: `docs/nts48/ledger/99두7876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C99Du7876

namespace I2

/-!
## 쟁점 99두7876-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s12] 원문: "미달한 세액에 대하여 가산세를 부과한 것은 정당"

**미증명** (rule_gap): 다툼: 감정평가액을 믿고 과소신고한 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 감정평가가 적정하지 않다는 판단에서 정당한 사유 없음을 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부가가치세를 적게 신고·납부한" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C99Du7876
