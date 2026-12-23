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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정되기 전의 것) 제39조 제1항 제2호" -/
  f1 : w.lawBefore = some 5579
  /-- [s8] 원문: "소외 회사의 발행주식총액 중 51%에 대한 실질적인 소유자로서" -/
  f2 : w.role = .shareholder
  /-- [s8] 원문: "원고는 소외 회사의 설립 당시부터 소외 6에게 20%의 지분을 양도한 1995. 5. 9.까지의 기간 동안 소외 회사의 발행주식총액 중 51%에 대한 실질적인 소유자로서" -/
  f3 : ({ rel := .self, bp := 5100 } : Holder) ∈ w.holders
  /-- [s8] 원문: "소외 회사의 발행주식총액 중 51%에 대한 실질적인 소유자로서" -/
  f4 : ∀ h, h ∈ w.holders → h.bp ≤ 5100

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "발행주식총액 51% 이상의 주식에 관한 권리를 실질적으로 행사하였으므로" -/
  a1 : w.exercises

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  refine .largest1994 (by simp [Y1994, hf.f1]) ⟨Or.inl hf.f2, ?_⟩ ⟨_, hf.f3, rfl, hf.f4⟩ ha.a1
  exact majority_of_self w _ hf.f3 rfl rfl (Or.inl ⟨by simp [Thr51, hf.f1], by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5579
    role := .shareholder
    holders := [{ rel := .self, bp := 5100 }]
    exercises := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2002Du4723
