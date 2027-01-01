import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2006-04-28 선고 2004두13837 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-28_2004두13837.md` (sha256 `be76e6e1e963c7f8…`).
문장 대장: `docs/ntc9/ledger/2004두13837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2004Du13837

namespace I1

/-!
## 쟁점 2004두13837-1 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s14] 원문: "이 사건 납세고지는 위법하다고 할 수밖에 없다"

이 판결이 스스로 세운 법리로 증명함: per_person_income, share_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "원고들에 대하여 양도소득세를 증액경정하여 부과하는" -/
  f1 : w.tax = some .income
  /-- [s6] 원문: "권병염의 사망 후 그의 공동상속인인 원고들에 대하여" -/
  f2 : w.succeeded = true
  /-- [s6] 원문: "그의 공동상속인인 원고들" -/
  f3 : w.coHeirs = true
  /-- [s14] 원문: "원고들이 각자 부담하여야 할 세액과 과세표준은 기재되어 있지 않음" -/
  f4 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, ∃ b, c = .heirList false b) → Unlawful w := by
  intro h
  refine ⟨.perPerson, .heirsIncome hf.f1 hf.f2 hf.f3, Or.inl hf.f4, ?_⟩
  rintro ⟨c, hc, hx⟩
  obtain ⟨b, rfl⟩ := h c hc
  exact absurd hx.2.1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    succeeded := true
    coHeirs := true
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2004Du13837
