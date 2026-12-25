import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1999-12-28 선고 98두3532 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-28_98두3532.md` (sha256 `c25a116ae3f5785c…`).
문장 대장: `docs/nts48/ledger/98두3532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C98Du3532

namespace I3

/-!
## 쟁점 98두3532-3 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s17] 원문: "원고가 양도차익이 없다 하여 양도소득세를 납부하지 않은 것에 대하여 정당한 이유가 있다고는 할 수 없고"

**미증명** (rule_gap): 다툼: 세무사를 통한 잘못된 기준시가 신고를 과세관청이 인정한 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "법령의 부지로 인한 것임이 명백"은 성격 판단 자체가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 양도차익이 없다 하여 양도소득세를 납부하지 않은" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C98Du3532
