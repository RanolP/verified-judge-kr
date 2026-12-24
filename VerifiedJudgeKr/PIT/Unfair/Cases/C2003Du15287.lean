import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2005-05-12 선고 2003두15287 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-12_2003두15287.md` (sha256 `f52e4b127a2b69f0…`).
문장 대장: `docs/pit101/ledger/2003두15287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2003Du15287

namespace I1

/-!
## 쟁점 2003두15287-1 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s19] 원문: "결국 원심의 인정과 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "소득세법 제41조" -/
  f1 : w.basis = .art41
  /-- [s19] 원문: "이 사건 회사에 임대하고" -/
  f2 : w.deal = .provide
  /-- [s19] 원문: "'시가'와 '적정 임대료'에 관하여는 아무런 주장·입증을 하지 않고 있으므로" -/
  f3 : w.marketNotAsserted = true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art41
    deal := .provide
    marketNotAsserted := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두15287-2 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s19] 원문: "결국 원심의 인정과 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "제101조" -/
  f1 : w.basis = .art101
  /-- [s19] 원문: "회사에 임대하고 매도함에 있어서" -/
  f2 : w.deal = .sale
  /-- [s19] 원문: "'시가'와 '적정 임대료'에 관하여는 아무런 주장·입증을 하지 않고 있으므로" -/
  f3 : w.marketNotAsserted = true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    deal := .sale
    marketNotAsserted := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2003Du15287
