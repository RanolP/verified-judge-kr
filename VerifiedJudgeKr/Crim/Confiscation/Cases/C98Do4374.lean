import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1999-04-09 선고 98도4374 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1999-04-09_98도4374.md` (sha256 `e8e9f820d0416011…`).
문장 대장: `docs/confisc48/ledger/98도4374.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C98Do4374

namespace I1

/-!
## 쟁점 98도4374-1 — 보정용

법원의 결론: 명한 추징액이 틀렸다
[s14] 원문: "이와 같은 위법은 판결에 영향을 미쳤음이 명백하므로"

이 판결이 스스로 세운 법리로 증명함: share_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "변호사법 제94조 소정의 추징에 관한 법리를 오해한" -/
  f1 : w.basis = .attorney116
  /-- [s15] 원문: "피고인이 분배받아 소비한 금 4,236,000원" -/
  f2 : w.split = some (.known 4236000)
  /-- [s14] 원문: "피고인으로부터 위 금 10,590,000원 전부를 추징한 제1심판결에 대한 피고인의 항소를 기각하였으니" -/
  f3 : w.ordered = some 10590000
  /-- [s13] 원문: "합계 금 10,590,000원을 위 공소외 1과 피고인이 6:4의 비율로 분배한 사실" -/
  f4 : w.total = some 10590000

theorem holding (w : World) (hf : Findings w) : ¬ AmountRight w := by
  rintro ⟨a, ho, t, ht, hd⟩
  simp only [hf.f3, Option.some.injEq] at ho
  subst ho
  simp [hf.f1, hf.f2] at hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    split := some (.known 4236000)
    ordered := some 10590000
    total := some 10590000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C98Do4374
