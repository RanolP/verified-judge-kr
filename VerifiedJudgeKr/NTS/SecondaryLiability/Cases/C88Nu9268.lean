import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-11-28 선고 88누9268 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-28_88누9268.md` (sha256 `4b7933a328bef340…`).
문장 대장: `docs/nts39/ledger/88누9268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu9268

namespace I1

/-!
## 쟁점 88누9268-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s13] 원문: "결국 원고법인은 위 소외회사의 과점주주로서 제2차 납세의무를 부담한다 할 것임에도"

**미증명** (no_facts): 1993년 개정 전 제39조 제2호(Obligor39.pre1993)를 쓰려면 Pre1993 w가 필요한데, 판결문에 '법률 제n호로 개정되기 전' 표기가 없고 원고에 대한 제2차 납세의무 납부고지일을 말하는 구절도 없다(선고일로 미루어 짐작하지 않는다). 주된 납세의무 성립일, 법인 재산의 부족을 말하는 구절도 없다. 과점주주 집단의 일원이라는 점(Oligo w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s12] 원문: "원고법인이 위 소외회사 주식총액의 51퍼센트 이상을 보유하고 있었으니" -/
  f2 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고법인이 위 소외회사 주식총액의 51퍼센트 이상을 보유하고 있었으니" -/
  a1 : ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .owned ∧ 5100 ≤ h.bp

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Oligo w := by
  obtain ⟨h, hm, hs, ho, hb⟩ := ha.a1
  refine ⟨Or.inl hf.f2, majority_of_self w h hm hs ho ?_⟩
  by_cases hd : w.accrualDate < 20070101
  · exact Or.inl ⟨by simp [Thr51, hf.f1, hd], hb⟩
  · exact Or.inr ⟨by simpa [Thr50, hf.f1] using Nat.le_of_not_lt hd, by omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 5200 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu9268
