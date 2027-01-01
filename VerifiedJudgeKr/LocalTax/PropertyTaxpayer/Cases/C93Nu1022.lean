import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1996-04-18 선고 93누1022 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-04-18_93누1022.md` (sha256 `f60cd2298a0833e0…`).
문장 대장: `docs/prop107/ledger/93누1022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C93Nu1022

namespace I1

/-!
## 쟁점 93누1022-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s27] 원문: "토지를 사실상으로 소유하고 있는 자"에 해당한다고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: operator_not_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "과세기준일인 1991. 6. 1." -/
  f1 : w.taxDate = 19910601
  /-- [s26] 원문: "원고는 토지구획정리조합으로서 토지구획정리사업의 시행자이고, 이 사건 토지는 모두 체비지예정지로 지정된 토지이며, 이 사건 토지에 대하여 이 사건 종합토지세 과세기준일인 1991. 6. 1. 현재 환지처분의 공고가 있지 아니하였다" -/
  f2 : w.holding = some .reservedLandOperator

theorem holding (w : World) (hf : Findings w) : ¬ ActualOwner w := by
  exact not_owner_of_reservedLandOperator w hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19910601
    holding := some .reservedLandOperator }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누1022-2 — hold-out(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s36] 원문: "사용자"에 해당한다고 볼 수도 없다"

이 판결이 스스로 세운 법리로 증명함: operator_not_owner, operator_temporary_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "과세기준일인 1991. 6. 1." -/
  f1 : w.taxDate = 19910601
  /-- [s26] 원문: "원고는 토지구획정리조합으로서 토지구획정리사업의 시행자이고, 이 사건 토지는 모두 체비지예정지로 지정된 토지이며, 이 사건 토지에 대하여 이 사건 종합토지세 과세기준일인 1991. 6. 1. 현재 환지처분의 공고가 있지 아니하였다" -/
  f2 : w.holding = some .reservedLandOperator
  /-- [s34] 원문: "이 사건 종합토지세 과세기준일인 1991. 6. 1. 현재 이 사건 토지는 시행자가 제3자에게 이를 처분하지 아니한 상태에서 관리하고 있고" -/
  f3 : w.kind = some .land

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  have hH := hf.f2
  intro h
  rcases h with h | h | h | h | h | h | h | h
  · exact not_owner_of_reservedLandOperator w hH h.2
  · rcases h.2.2.2.2.2 with g | g
    · rw [hf.f1] at g; exact absurd g (by decide)
    · exact absurd (hf.f3.symm.trans g) (by simp)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · have g := h.2; rw [hf.f1] at g; exact absurd g (by decide)
  · exact not_user_of_reservedLandOperator w hH h
  · exact absurd (hH.symm.trans h.1) (by simp)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19910601
    holding := some .reservedLandOperator
    kind := some .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C93Nu1022
