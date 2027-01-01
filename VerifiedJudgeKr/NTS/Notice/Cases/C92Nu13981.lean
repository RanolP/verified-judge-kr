import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1993-07-13 선고 92누13981 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-13_92누13981.md` (sha256 `f57d17760c344257…`).
문장 대장: `docs/ntc9/ledger/92누13981.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C92Nu13981

namespace I1

/-!
## 쟁점 92누13981-1 — hold-out(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s9] 원문: "납세고지서의 하자와 그 치유에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: prior_doc_cure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지방세 과세예고를 한 사실" -/
  f1 : w.tax = some .local
  /-- [s9] 원문: "과세대상 물건과 세목 및 세액만이 기재되고 과세표준이나 세율은 기재되지 아니한 납세고지서를 발부하였으나" -/
  f2 : .base ∈ w.missing ∧ .rate ∈ w.missing
  /-- [s9] 원문: "과세대상 물건과 과세표준액, 세율, 세액산출근거, 과세근거법령 등을 기재한 서면에 의하여 지방세 과세예고를 한 사실" -/
  f3 : .priorDoc .preNotice [.base, .rate, .basis] ∈ w.cureFacts

theorem holding (w : World) (hf : Findings w) : (∀ i, Lacks w i → i = .base ∨ i = .rate ∨ i = .basis) → ¬ Unlawful w := by
  rintro h ⟨i, _, hl, hn⟩
  exact hn ⟨_, hf.f3, Or.inl rfl, by rcases h i hl with rfl | rfl | rfl <;> simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .local
    missing := [.base, .rate]
    cureFacts := [.priorDoc .preNotice [.base, .rate, .basis]] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C92Nu13981
