import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2025-12-04 선고 2025두34494 (증여세부과처분취소[주주의 특수관계인이 회사에 무상으로 대여한 금전채권의 소멸시효가 완성된 이후 시기의 적정 이자 상당액을 증여이익으로 의제하여 증여세를 과세한 사건])

원문: precedent-kr `세무/대법원/대법원_2025-12-04_2025두34494.md` (sha256 `2de223726c2a0c0a…`).
문장 대장: `docs/gift38/ledger/2025두34494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2025Du34494

namespace I1

/-!
## 쟁점 2025두34494-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s26] 원문: "이러한 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: extinct_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제45조의5 제1항에 규정된 ‘특정법인’인" -/
  f1 : w.basis = some .specificCorpDeemed
  /-- [s14] 원문: "금전을 무상으로 제공받는 거래" -/
  f2 : w.moneyLoanFree = true
  /-- [s10] 원문: "2002. 6. 26.부터 2011. 9. 9.까지" -/
  f3 : w.lastLoanOn = some 20110909
  /-- [s15] 원문: "귀속연도를 2017년부터 2020년까지로 하는 각 증여세" -/
  f4 : w.taxedFrom = some 20170101

theorem holding (w : World) (hf : Findings w) : w.limitationTolled ∨ ¬ Lawful w := by
  by_cases ht : w.limitationTolled
  · exact Or.inl ht
  · exact Or.inr fun h => h.loanClaim hf.f1 hf.f2 ⟨ht, _, _, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorpDeemed
    moneyLoanFree := true
    lastLoanOn := some 20110909
    taxedFrom := some 20170101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2025Du34494
