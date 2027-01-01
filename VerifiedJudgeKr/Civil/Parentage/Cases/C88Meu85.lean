import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1988-05-10 선고 88므85 (인지)

원문: precedent-kr `가사/대법원/대법원_1988-05-10_88므85.md` (sha256 `b6da466644bb0f9b…`).
문장 대장: `docs/parent847/ledger/88므85.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C88Meu85

namespace I1

/-!
## 쟁점 88므85-1 — 보정용

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s29] 원문: "청구인이 이사건 인지청구를 할 수 있다고 본 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: presumption_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 인지청구" -/
  f1 : w.suit = some .recognition
  /-- [s33] 원문: "실제로는 그 이전인 1952.8.경부터 이혼하기로 합의하여 서로 별거하던 중 1955.8.경부터 피청구인과 정교관계를 맺어 1956.10.6 그 사이에서 청구인을 출산한 사실" -/
  f2 : w.living = some .deFactoDivorced

theorem holding (w : World) (hf : Findings w) : OpenAction w := by
  exact ⟨Or.inr hf.f1, Or.inr (Or.inr (Or.inl (Or.inr (Or.inl hf.f2))))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    living := some .deFactoDivorced }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C88Meu85
