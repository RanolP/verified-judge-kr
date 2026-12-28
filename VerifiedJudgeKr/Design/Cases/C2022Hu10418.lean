import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2026-01-15 선고 2022후10418 (권리범위확인(디)[확인대상 디자인이 등록디자인의 디자인권 권리범위에 속하는지 문제된 사건])

원문: precedent-kr `특허/대법원/대법원_2026-01-15_2022후10418.md` (sha256 `cc3610c1870099b8…`).
문장 대장: `docs/design33/ledger/2022후10418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2022Hu10418

namespace I1

/-!
## 쟁점 2022후10418-1 — 보정용

법원의 결론: 권리범위확인심판의 확인의 이익이 없다
[s10] 원문: "피고들의 이 사건 적극적 권리범위 확인심판 청구는 확인의 이익이 없어 부적법하다"

이 판결이 스스로 세운 법리로 증명함: scope_practised
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고들의 이 사건 적극적 권리범위 확인심판 청구" -/
  f1 : w.scopeKind = some .positive
  /-- [s10] 원문: "확인대상 디자인은 이 사건 심결 당시 원고가 실시하고 있는 디자인이라고 할 수 없으므로" -/
  f2 : w.practises = some false

theorem holding (w : World) (hf : Findings w) : NoScopeInterest w := by
  exact ⟨by simp [hf.f1], Or.inr ⟨hf.f1, hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .positive
    practises := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2022Hu10418
