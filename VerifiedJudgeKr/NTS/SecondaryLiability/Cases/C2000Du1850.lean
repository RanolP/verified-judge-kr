import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2002-03-15 선고 2000두1850 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-15_2000두1850.md` (sha256 `af6ccfe510296f04…`).
문장 대장: `docs/nts39/ledger/2000두1850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2000Du1850

namespace I1

/-!
## 쟁점 2000두1850-1 — 보정용

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 주식 5,100주(51%)를 넘겨받은 소외 2가 원고와 특수관계에 있지 않다는 것을 말하는 구절이 없다(판결문은 소외 2를 '소외 회사의 감사'라고만 적었다). 그 구절이 없으면 원고(30%)와 소외 2(51%)를 합한 집단이 과점주주 집단이 아니라는 것을 규칙으로 끌어낼 수 없다. 결론 문장('과점주주에 해당하지 않는다')을 그대로 전제로 받는 것은 순환이라 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정되기 전의 것) 제39조 제1항 제2호, 제2항" -/
  f1 : w.lawBefore = some 5579
  /-- [s8] 원문: "원고가 3,000주" -/
  f2 : w.role = .shareholder
  /-- [s8] 원문: "소외 회사의 '주주명부'(갑 제5호증의 2, 1996. 3. 11. 공증된 임시주주총회의사록에 첨부된 것임)상으로도 소외 2가 5,100주, 원고가 3,000주, 소외 3이 1,900주의 주식을 각 소유하는 것으로 명의개서가 이루어졌으며" -/
  f3 : w.holders = [{ rel := .other, bp := 5100, status := .registered }, { rel := .self, bp := 3000, status := .registered }, { rel := .other, bp := 1900, status := .registered }]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.specialRel { rel := .other, bp := 5100, status := .registered } → ¬ Liable39 w := by
  intro hn
  apply not_liable39_of_not_obligor
  apply not_obligor_of_not_majority w (by simp [hf.f2])
  intro ⟨hs, hsub, _, hall, ht⟩
  rw [hf.f3] at hsub
  cases hsub with
  | cons _ h1 =>
    have hle := bpSum_le_of_sublist h1
    have ht' := thresholdMet_mono w hle ht
    simp [ThresholdMet, Thr51, Thr50, hf.f1, bpSum] at ht'
  | cons₂ _ h1 =>
    have hc := hall _ (List.mem_cons_self _ _)
    rcases hc.2 with hr | hr | ⟨_, _, hp, _⟩
    · exact hr
    · exact hn hr.2
    · cases hp

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5579
    role := .shareholder
    holders := [{ rel := .other, bp := 5100, status := .registered }, { rel := .self, bp := 3000, status := .registered }, { rel := .other, bp := 1900, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2000Du1850
