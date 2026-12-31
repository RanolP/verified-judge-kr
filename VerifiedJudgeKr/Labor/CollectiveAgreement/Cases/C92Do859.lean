import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1992-11-10 선고 92도859 (노동쟁의조정법위반)

원문: precedent-kr `형사/대법원/대법원_1992-11-10_92도859.md` (sha256 `5704eaebb56e2267…`).
문장 대장: `docs/cba32/ledger/92도859.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C92Do859

namespace I1

/-!
## 쟁점 92도859-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s14] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: added_issue
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "노동쟁의발생신고를 하고 냉각기간을 거쳐 적법한 쟁의행위를 하여오던 중" -/
  f1 : w.coolingMet = some true
  /-- [s7] 원문: "1990.1.5. 국회현장으로 출근하였으나 국회정문에서 제지당하자 이에 항의하여 07:00경부터 국회청사 안의 위 회사 사무실에서 전 조합원들과 함께 작업을 거부하고" -/
  f2 : ∃ s, w.strikeOn = some s ∧ s ≤ 19900105
  /-- [s13] 원문: "임금인상 등 근로조건의 개선을 요구하며 단체교섭을 요청하였으나 그 교섭이 이루어지지 아니하여" -/
  f3 : w.priorUnsettled = some true
  /-- [s13] 원문: "이에 항의하여 그 해고 또는 전직처분을 철회하라는 구호를 제창하는 등 농성(쟁의행위)을 계속한 사실" -/
  f4 : w.addedIssue = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "적법한 쟁의행위를 하여오던 중" -/
  a1 : w.priorLawful = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AddedNoNewMediation w := by
  obtain ⟨s, hs, h⟩ := hf.f2
  exact ⟨⟨s, hs, Or.inr ⟨Nat.lt_of_le_of_lt h (by decide), hf.f1⟩⟩, ha.a1, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19891201
    coolingMet := some true
    priorUnsettled := some true
    addedIssue := some true
    priorLawful := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C92Do859
