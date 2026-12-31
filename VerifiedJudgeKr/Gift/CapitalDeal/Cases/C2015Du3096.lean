import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2017-09-26 선고 2015두3096 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-26_2015두3096.md` (sha256 `ac140c7c1d1d826e…`).
문장 대장: `docs/gift38/ledger/2015두3096.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2015Du3096

namespace I1

/-!
## 쟁점 2015두3096-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s17] 원문: "이 사건 조항에 따라 증여세를 과세하더라도 구 상증세법 제2조 제2항이나 그 단서에 위반되지 않는다"

이 판결이 스스로 세운 법리로 증명함: no_income_no_bar
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "합병상장이익의 수증자인 원고들" -/
  f1 : w.basis = some .listing
  /-- [s18] 원문: "합병으로 인한 의제배당소득이 존재하지 않아 소득세가 과세되지 않으며" -/
  f2 : w.incomeTax = some .noIncome

theorem holding (w : World) (hf : Findings w) : ¬ IncomeTaxBar w := by
  rintro (h | ⟨h, _⟩) <;> rw [hf.f2] at h <;> cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    incomeTax := some .noIncome }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2015Du3096
