import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2009-06-25 선고 2007두10891 (부당해고등구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-06-25_2007두10891.md` (sha256 `63a720e5ab595437…`).
문장 대장: `docs/cba32/ledger/2007두10891.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2007Du10891

namespace I1

/-!
## 쟁점 2007두10891-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s32] 원문: "제41조 제1항에서 정한 절차를 적법하게 이행한 것이라 할 것이다"

**미증명** (no_facts): VoteOk w에는 조합원 과반수의 찬성이 필요한데 조합원 수가 다투어졌고 확정되지 않았다. '총 102명의 조합원'(s28)은 노동조합 쪽이 발표한 내용이고, 원심은 109명(또는 108명)으로 보아 53명이 과반수가 아니라고 했으며(s18), 대법원은 102명을 노동조합 쪽의 주장으로 소개하면서 해고자들의 조합원 자격을 가려보았어야 한다고 했다. s31의 '조합원 과반수의 찬성을 얻음으로써'는 바로 그 다툰 점의 결론이라 majorityFound로 받지 않았다. 투표의 단위가 쟁의행위의 단위(지회)와 맞는다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "쟁의행위에 대한 찬반투표를 실시하여" -/
  f1 : w.voteHeld = some true
  /-- [s31] 원문: "사내하청지회에 한정한 쟁의행위를 예정하고 있었으므로" -/
  f2 : w.strikeUnit = some .branch
  /-- [s28] 원문: "사내하청지회의 조합원을 대상으로 쟁의행위에 대한 찬반투표를 실시하여" -/
  f3 : w.voteUnit = some .branch
  /-- [s18] 원문: "조합원 63명이 참석하여 그 중 53명이 찬성하여" -/
  f4 : w.yes = some 53

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.voteHeld = some true ∧ VoteUnitOk w := by
  exact ⟨hf.f1, _, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voteHeld := some true
    strikeUnit := some .branch
    voteUnit := some .branch
    yes := some 53 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2007Du10891
