import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2004-09-24 선고 2004도4641 (업무방해)

원문: precedent-kr `형사/대법원/대법원_2004-09-24_2004도4641.md` (sha256 `58d1d4edfa3b760e…`).
문장 대장: `docs/cba32/ledger/2004도4641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2004Do4641

namespace I1

/-!
## 쟁점 2004도4641-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s9] 원문: "협력업체노동조합의 전 조합원의 과반수 찬성이 없어도 이 사건 쟁의행위는 절차적으로 적법하다고 판단하였다"

**미증명** (no_facts): VoteOk w에는 쟁의행위가 예정된 단위가 그 지부라는 사실(strikeUnit = branch)이 필요한데, 총파업이 아니라 한국펠저 지부에 한정된 쟁의행위였다고 인정하는 구절이 없다. s9는 지부 조합원이 쟁의행위를 결의했다고만 하고, s11은 쟁의행위의 목적이 한국펠저 주식회사와의 단체협약체결이었고 전체적으로 협력업체노동조합의 지침에 따랐다고만 한다. 지부 조합원 과반수의 찬성(15명 중 14명)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "쟁의행위 찬반투표를 하여" -/
  f1 : w.voteHeld = some true
  /-- [s9] 원문: "한국펠저 지부의 전체 조합원 15명 중 14명이 참석하여 쟁의행위 찬반투표를 하여" -/
  f2 : w.voteUnit = some .branch
  /-- [s9] 원문: "한국펠저 지부의 전체 조합원 15명" -/
  f3 : w.members = some 15
  /-- [s9] 원문: "14명이 참석하여 쟁의행위 찬반투표를 하여 참석자 전원의 찬성으로" -/
  f4 : w.yes = some 14

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.voteHeld = some true ∧ MajorityYes w := by
  exact ⟨hf.f1, Or.inr ⟨15, 14, hf.f3, hf.f4, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voteHeld := some true
    voteUnit := some .branch
    members := some 15
    yes := some 14 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2004Do4641
