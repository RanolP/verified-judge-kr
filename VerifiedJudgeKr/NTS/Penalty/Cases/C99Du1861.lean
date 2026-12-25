import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2002-03-29 선고 99두1861 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-29_99두1861.md` (sha256 `37a886a985a56394…`).
문장 대장: `docs/nts48/ledger/99두1861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C99Du1861

namespace I4

/-!
## 쟁점 99두1861-4 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s24] 원문: "그 의무해태를 탓할 수 없는 정당한 사유가 있는 경우에 해당한다고 볼 수는 없다"

**미증명** (rule_gap): 다툼: 과세협의 기준 이상 신고하면 조사가 없다고 생각해 과소신고한 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "수입금액의 상당 부분을 누락시켜 과소 신고" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Penalty.Cases.C99Du1861
