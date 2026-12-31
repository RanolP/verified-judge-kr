import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2001-06-29 선고 99두11936 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-29_99두11936.md` (sha256 `4a7a435ffcd28221…`).
문장 대장: `docs/pit101/ledger/99두11936.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C99Du11936

namespace I1

/-!
## 쟁점 99두11936-1 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s10] 원문: "법 제55조 제1항의 부당행위계산 부인의 대상이 되지 않는다"

이 판결이 스스로 세운 법리로 증명함: interest_before_maturity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s9] 원문: "변제기까지의 이자를 받지 않기로 다시 약정" -/
  f2 : w.income = .agreedRateBeforeMaturity
  /-- [s9] 원문: "이자를 받지 않기로" -/
  f3 : w.deal = .provide

theorem holding (w : World) (hf : Findings w) : ¬ Denied w := by
  intro h
  have hi := h.1.1
  simp [IncomeCovered, hf.f1, hf.f2] at hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    income := .agreedRateBeforeMaturity
    deal := .provide }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C99Du11936
