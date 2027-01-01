import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2003-09-26 선고 2002두4723 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-26_2002두4723.md` (sha256 `b6e17f3c80385153…`).
문장 대장: `docs/nts39/ledger/2002두4723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2002Du4723

namespace I1

/-!
## 쟁점 2002두4723-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "이러한 원심의 조치는 모두 옳은 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정되기 전의 것) 제39조 제1항 제2호" -/
  f1 : w.lawBefore = some 5579
  /-- [s8] 원문: "원고는 1991. 6.경 소외 1과 함께 근무복 등을 생산, 판매하는 세동어패럴 주식회사(이하 '소외 회사'라 한다)를 설립하면서 3,000만 원을 출자하여 소외 회사의 발행주식총액 중 60%" -/
  f2 : w.role = .shareholder
  /-- [s8] 원문: "원고는 1992. 6. 10. 소외 4에게 발행주식총액의 9%(원고 명의 8% 및 소외 3 외 3인 명의 1%)를, 1995. 5. 9. 소외 6에게 발행주식총액의 20%를 각 양도한 사실" -/
  f3 : ({ rel := .self, bp := 5100 } : Holder) ∈ w.holders
  /-- [s8] 원문: "소외 회사의 발행주식총액 중 51%에 대한 실질적인 소유자로서" -/
  f4 : ∀ h, h ∈ w.holders → h.bp ≤ 5100
  /-- [s8] 원문: "그 지분권에 기하여 자신을 소외 회사의 대표이사로 선임하거나" -/
  f5 : Act.votes ∈ w.acts
  /-- [s8] 원문: "정기적으로 업무관련 결재를 하였던 사실" -/
  f6 : Act.runs ∈ w.acts
  /-- [s8] 원문: "원고는 1991. 6. 1.부터 1995. 5. 22.까지 소외 회사의 이사로" -/
  f7 : Act.officer ∈ w.acts

theorem holding (w : World) (hf : Findings w) : Obligor39 w := by
  have hT : ThresholdMet w 5100 := Or.inl ⟨by simp [Thr51, hf.f1], by decide⟩
  have hOwn : OwnMajority w := by
    refine ⟨[{ rel := .self, bp := 5100 }], List.singleton_sublist.mpr hf.f3, ⟨{ rel := .self, bp := 5100 }, by simp, rfl⟩, ?_, by simpa [bpSum] using hT⟩
    intro x hx
    simp at hx
    subst hx
    exact ⟨rfl, trivial⟩
  exact .largestShown1994 (by simp [Y1994, hf.f1]) ⟨Or.inl hf.f2, majority_of_own w hOwn⟩ ⟨_, hf.f3, rfl, hf.f4⟩ ⟨hOwn, hf.f7, Or.inr (Or.inr hf.f5)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5579
    role := .shareholder
    holders := [{ rel := .self, bp := 5100 }]
    acts := [.votes, .runs, .officer] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2002Du4723
