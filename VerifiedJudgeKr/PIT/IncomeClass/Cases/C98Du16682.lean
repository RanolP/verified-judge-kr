import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2000-03-28 선고 98두16682 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-28_98두16682.md` (sha256 `02159cdfe23ee08f…`).
문장 대장: `docs/pit20/ledger/98두16682.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C98Du16682

namespace I2

/-!
## 쟁점 98두16682-2 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s17] 원문: "소득세법 제25조 제1항 제12호 소정의 기타소득에 해당한다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "영업권 취득자금의 반환 명목으로 각 지급받은 이 사건 금원 자체" -/
  f1 : w.payment = some .moneyItself

theorem holding (w : World) (hf : Findings w) : ¬ RelatedPartyBenefit w := by
  intro h
  exact absurd (hf.f1.symm.trans h.2.2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .moneyItself }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C98Du16682
