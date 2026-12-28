import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2000-01-28 선고 99므1817 (인지)

원문: precedent-kr `가사/대법원/대법원_2000-01-28_99므1817.md` (sha256 `02a74dc59b2d2b11…`).
문장 대장: `docs/parent847/ledger/99므1817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C99Meu1817

namespace I1

/-!
## 쟁점 99므1817-1 — 보정용

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s11] 원문: "그와 같은 경우에는 곧바로 생부모를 상대로 인지청구를 할 수 있으므로, 같은 취지의 원심의 판단도 정당하고"

이 판결이 스스로 세운 법리로 증명함: not_by_wife
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "곧바로 생부모를 상대로 인지청구를 할 수 있으므로, 같은 취지의 원심의 판단도 정당하고" -/
  f1 : w.suit = some .recognition
  /-- [s9] 원문: "소외 3이 출산한 원고를 입양한 후 마치 원고가 1959. 8. 3. 그들 사이에서 출생한 양 허위의 출생신고를 마친 사실" -/
  f2 : w.conception = some .notByWife

theorem holding (w : World) (hf : Findings w) : OpenAction w := by
  exact ⟨Or.inr hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    conception := some .notByWife }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C99Meu1817
