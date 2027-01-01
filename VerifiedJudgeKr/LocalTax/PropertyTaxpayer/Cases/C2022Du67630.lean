import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2025-08-14 선고 2022두67630 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2025-08-14_2022두67630.md` (sha256 `5896fe8cb62208f1…`).
문장 대장: `docs/prop107/ledger/2022두67630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2022Du67630

namespace I1

/-!
## 쟁점 2022두67630-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s26] 원문: "원고들이 이 사건 각 부동산에 관하여 실질적인 위탁자 지위에서 재산세 등 납세의무를 부담한다고 본 원심의 판단이 정당한 이상"

**미증명** (rule_gap): 위탁자 지위 이전이 가장행위인지가 다툼이다. 판결의 법리는 "가장행위로 볼 특별한 사정"의 요건을 적지 않아, 원심의 "가장행위에 해당한다"를 전제로 받으면 결론과 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "과세기준일인 2021. 6. 1." -/
  f1 : w.taxDate = 20210601
  /-- [s12] 원문: "소유권이전등기 및 신탁등기를 마쳐 주었다" -/
  f2 : w.trustRegistered = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20210601
    trustRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022두67630-2 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s28] 원문: "피고가 위 원고들을 납세의무자로 보아 재산세를 부과한 처분은 적법하다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "2021년 재산세(주택1기분) 과세기준일인 2021. 6. 1." -/
  f1 : w.taxDate = 20210601
  /-- [s16] 원문: "2021. 5. 31. 신탁등기 말소 및 신탁재산 귀속을 원인으로 한 위 원고들 명의의 각 소유권이전등기가 이루어졌다" -/
  f2 : w.holding = some .reRegisteredAfterTrust

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide), ActualOwner.reRegistered hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20210601
    holding := some .reRegisteredAfterTrust }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C2022Du67630
