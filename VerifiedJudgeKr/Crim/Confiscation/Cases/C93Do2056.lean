import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1993-10-12 선고 93도2056 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1993-10-12_93도2056.md` (sha256 `9f5f5125a270fcfb…`).
문장 대장: `docs/confisc48/ledger/93도2056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C93Do2056

namespace I1

/-!
## 쟁점 93도2056-1 — 보정용

법원의 결론: 명한 추징액이 틀렸다
[s19] 원문: "이 사건에서 피고인으로부터 추징하여야 할 금액은 금 2,000,000원뿐이라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: share_bribe
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "형법 제134조에 따라 그 가액을 추징하기로 하며" -/
  f1 : w.basis = .bribe134
  /-- [s18] 원문: "합계 금 7,000,000원의 뇌물을 수수한 다음" -/
  f2 : w.total = some 7000000
  /-- [s19] 원문: "금 2,000,000원만을 분배받아 소비한 사실을 인정할 수 있으므로" -/
  f3 : w.split = some (.known 2000000)
  /-- [s20] 원문: "금 7,000,000원을 추징한 제1심판결에 대한 피고인의 항소를 기각하였으니" -/
  f4 : w.ordered = some 7000000

theorem holding (w : World) (hf : Findings w) : ¬ AmountRight w := by
  apply not_right_of_mismatch
  simp [AmountMatches, DueAmount, Discretionary, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    total := some 7000000
    split := some (.known 2000000)
    ordered := some 7000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C93Do2056
