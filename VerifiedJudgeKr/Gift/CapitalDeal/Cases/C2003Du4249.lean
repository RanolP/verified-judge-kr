import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2003-11-28 선고 2003두4249 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-28_2003두4249.md` (sha256 `42d5a341a7c52dd4…`).
문장 대장: `docs/gift38/ledger/2003두4249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2003Du4249

namespace I1

/-!
## 쟁점 2003두4249-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s9] 원문: "시행령 제31조 제5항 소정의 증여의제가액 산정방법에 관한 법리를 오해한 위법"

이 판결이 스스로 세운 법리로 증명함: before_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "제41조에 따라" -/
  f1 : w.basis = some .specificCorp
  /-- [s7] 원문: "채무면제액을 총발행주식으로 나눈 다음 원고들의 소유주식수를 곱하는 방법으로 의제되는 이익을 산정" -/
  f2 : w.gainCalc = some .amountOverShares

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.calcOk hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    gainCalc := some .amountOverShares }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2003Du4249
