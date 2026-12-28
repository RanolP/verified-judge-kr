import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1993-02-09 선고 92다27102 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_1993-02-09_92다27102.md` (sha256 `2cddbf4fb5861016…`).
문장 대장: `docs/cba32/ledger/92다27102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C92Da27102

namespace I1

/-!
## 쟁점 92다27102-1 — 보정용

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s32] 원문: "위 단체협약은 피고 법인이 원고들을 징계할 때까지 그 효력이 지속되고 있었다고 보는 것이 상당하다"

**미증명** (rule_gap): 규칙의 InForce는 불확정기한부 자동연장(openEnded)에서 해지 통고가 없었다는 사실(noticeGiven = some false)이나 6월이 지나지 않은 통고(NoticePending)를 요구한다. 판결문에는 해지 통고의 유무를 말하는 구절이 없다. 법원은 해지를 문제 삼지 않고 갱신 교섭이 결렬되거나 거부되지 않고 정상적으로 진행 중이었다고 보아 효력을 인정했다. 해지 통고 6월 규정(1998. 5. 1. 시행)이 없던 때의 협약이어서 규칙의 이 요건이 당시 법원의 판단 구조에 맞지 않는다. 통고가 없었다고 짐작해 전제로 넣지 않았다. 본래 유효기간의 경과, 자동연장 약정, 새 협약의 미체결까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "1988.6.21. 단체협약(이하 위 단체협약이라고 한다)이 체결되었는데" -/
  f1 : w.concludedOn = some 19880621
  /-- [s25] 원문: "그 유효기간은 체결일로부터 2년(임금협정은 1년)이고" -/
  f2 : w.termStart = some 19880621
  /-- [s39] 원문: "노동조합원에 대한 징계 중 감봉이나 해고의 경우에는 반드시 노동조합측 징계위원 2명이 포함된 징계위원회의 의결을 거쳐야 함" -/
  f3 : w.wageAgreement = some false
  /-- [s28] 원문: "같은 달 29. 징계해고 하였다는 것" -/
  f4 : w.atDate = some 19900929
  /-- [s25] 원문: "유효기간이 만료된 이후에도 갱신체결을 위한 교섭이 진행중일 때에는 단체협약의 효력은 지속하고" -/
  f5 : w.ext = some .openEnded
  /-- [s25] 원문: "5차에 걸쳐 단체협약개정을 위한 교섭이 진행되던 중" -/
  f6 : w.bargaining = some true
  /-- [s28] 원문: "더 이상 단체협약개정을 위한 협상이 진행되지 아니하였다는 것이고" -/
  f7 : w.newAgreement = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TermOver w 19900929 ∧ w.ext = some .openEnded ∧ w.newAgreement = some false := by
  exact ⟨Or.inr (Or.inl ⟨_, ⟨_, _, 24, hf.f2, hf.f1, by simp [capMonths, hf.f3], rfl⟩, by decide⟩), hf.f5, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19880621
    termStart := some 19880621
    wageAgreement := some false
    atDate := some 19900929
    ext := some .openEnded
    bargaining := some true
    newAgreement := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C92Da27102
