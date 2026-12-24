import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1996-02-09 선고 95누3596 (취득세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-02-09_95누3596.md` (sha256 `e5ff811c631709e9…`).
문장 대장: `docs/nts48/ledger/95누3596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C95Nu3596

namespace I1

/-!
## 쟁점 95누3596-1 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s12] 원문: "납부의무불이행에 관하여 정당한 사유가 있다고 할 수는 없다"

**미증명** (rule_gap): 다툼: 기한 전 징수유예 신청 후 결정을 기다리며 납부하지 않은 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "징수유예사유가 발생하였다고 하여 곧바로 … 볼 수 없을 뿐만 아니라"는 언제 정당한 사유가 아닌지를 정하지 않는다. 징수유예 통지서 발부일은 판결에 없어(결정일 1993.10.6.만 있다) 기한 당시 효력이 없었다는 부분 증명은 내렸다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "유예신청한 신고세액을 납부하지 아니한 채 납부기한을 도과" -/
  f1 : w.reportedShort = true
  /-- [s11] 원문: "자진신고납부기한은 취득일로부터 30일 이내인 같은 해 9. 22." -/
  f2 : w.deadline = some 19930922

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    deadline := some 19930922 }

theorem consistent : Findings model := by
  refine ⟨?_, rfl⟩
  intro n h
  cases h
  exact Nat.le_refl _

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C95Nu3596
