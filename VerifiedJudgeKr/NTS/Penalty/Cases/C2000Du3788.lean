import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2001-11-13 선고 2000두3788 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-13_2000두3788.md` (sha256 `35f4af22b9ef22e2…`).
문장 대장: `docs/nts48/ledger/2000두3788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2000Du3788

namespace I4

/-!
## 쟁점 2000두3788-4 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s21] 원문: "정당한 사유가 있는 경우에 해당하지 않는다고 판단한 것은 정당"

**미증명** (rule_gap): 다툼: 비업무용 토지가 아니라고 보고 신고한 것이 세법의 오해에 불과한가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "세법의 오해 등에 불과"는 결론과 같은 성격 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이미 납부한 세액을 공제한 취득세로" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Penalty.Cases.C2000Du3788
