import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1999-12-24 선고 98두7350 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-24_98두7350.md` (sha256 `8231968251fe90e7…`).
문장 대장: `docs/cit67/ledger/98두7350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C98Du7350

namespace I1

/-!
## 쟁점 98두7350-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s19] 원문: "위 처분이 위법하지 아니하다고 판단한 그 결론은 결과적으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: actual_attribution, recovery_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 회장이라는 직함으로 소외 회사의 경영을 맡아" -/
  f1 : w.position = some .unregisteredManager
  /-- [s8] 원문: "소외 회사의 경영을 맡아 사실상 지배해 오면서" -/
  f2 : w.performed = some true
  /-- [s17] 원문: "부외예탁금 중 도합 금 16,415,000,000원을 이 사건 부동산의 매입 등 개인적 용도에 사용하였다는 것이고" -/
  f3 : w.gain = some .personalUse
  /-- [s18] 원문: "원고가 1987년도에는 1987. 9. 23. 구속되기 이전까지 도합 금 6,955,000,000원의 부외예탁금을 유용하여 이 사건 부동산의 일부를 매입함으로써" -/
  f4 : w.takenIn = some (1987, 6955000000)
  /-- [s18] 원문: "금 385,031,075원을 과세표준으로 하여 세액을 산정한 1987년 귀속분 종합소득세" -/
  f5 : w.taxedIn = some (1987, 385031075)

theorem holding (w : World) (hf : Findings w) : ¬ ActualExempt w → ActualChargeable w ∧ TaxedWithin w := by
  exact fun h => ⟨⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2⟩))), Or.inl hf.f3, h⟩, 1987, 6955000000, 385031075, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unregisteredManager
    performed := some true
    gain := some .personalUse
    takenIn := some (1987, 6955000000)
    taxedIn := some (1987, 385031075) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두7350-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s21] 원문: "원고에게 현실적으로 소득이 귀속되었다고 볼 수 없는 이상"

**미증명** (vocab_gap): 다툼은 1988년에 귀속된 소득이 있는지(유용은 1985~1987년)다. 규칙에 사용 시점·귀속연도의 축이 없다.
-/

end I2

end VJK.CIT.Disposition.Cases.C98Du7350
