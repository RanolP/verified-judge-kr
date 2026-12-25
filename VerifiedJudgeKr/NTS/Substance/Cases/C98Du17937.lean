import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2000-11-28 선고 98두17937 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-28_98두17937.md` (sha256 `b1b74323b9191023…`).
문장 대장: `docs/nts14/ledger/98두17937.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C98Du17937

namespace I1

/-!
## 쟁점 98두17937-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s7] 원문: "원고들의 주장을 배척한 것은 정당"

**미증명** (rule_gap): 부동산이 피상속인 소유인지 명의신탁 재산인지의 사실인정만 다툼이고, "소유였다"는 인정은 곧 결론이라 규칙으로 따질 것이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 98두17937-2 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s10] 원문: "상속세액을 산정한 것이 적법하다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: inheritance_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 부동산을 상속한 원고들로부터" -/
  f1 : w.inherited
  /-- [s10] 원문: "증여세가 각 부과된 뒤 이 법원의 판결을 거쳐 최종적으로 그 각 부과처분이 확정된" -/
  f2 : w.deemedGiftToThirdTaxed

theorem holding (w : World) (hf : Findings w) : InheritanceNotDoubleTaxed w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inherited := True,
    deemedGiftToThirdTaxed := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C98Du17937
