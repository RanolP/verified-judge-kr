import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2010-11-11 선고 2008두5773 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-11-11_2008두5773.md` (sha256 `a2ea0c46f1fa4d0b…`).
문장 대장: `docs/ntc9/ledger/2008두5773.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2008Du5773

namespace I1

/-!
## 쟁점 2008두5773-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s19] 원문: "납세고지서 기재사항의 하자에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: prior_doc_cure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "지방세 등의 세율을 기재하지는 아니하였으나" -/
  f1 : w.tax = some .local
  /-- [s18] 원문: "지방세 등의 세율을 기재하지는 아니하였으나" -/
  f2 : .rate ∈ w.missing
  /-- [s18] 원문: "피고가 이 사건 제1 부과처분 이전에 보낸 과세예고통지서에 과세표준과 세율, 세액 등이 기재되어 있어" -/
  f3 : .priorDoc .preNotice [.base, .rate, .amount] ∈ w.cureFacts

theorem holding (w : World) (hf : Findings w) : (∀ i, Lacks w i → i = .rate) → ¬ Unlawful w := by
  rintro h ⟨i, _, hl, hn⟩
  have hi := h i hl
  subst hi
  exact hn ⟨_, hf.f3, Or.inl rfl, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .local
    missing := [.rate]
    cureFacts := [.priorDoc .preNotice [.base, .rate, .amount]] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2008Du5773
