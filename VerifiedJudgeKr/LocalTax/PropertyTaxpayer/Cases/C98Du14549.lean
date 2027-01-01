import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1999-09-07 선고 98두14549 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-09-07_98두14549.md` (sha256 `6a521c7fea0af1ef…`).
문장 대장: `docs/prop107/ledger/98두14549.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C98Du14549

namespace I2

/-!
## 쟁점 98두14549-2 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s11] 원문: "원고는 사실상 소유자로서 종합토지세 납세의무자라고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: acquisition_time, reclaimed_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "과세기준일인 1996. 6. 1." -/
  f1 : w.taxDate = 19960601
  /-- [s10] 원문: "공유수면 매립공사 준공인가 전에 사용허가를 받은" -/
  f2 : w.holding = some .reclaimer
  /-- [s11] 원문: "원고가 1996. 5. 16. 이 사건 토지에 대하여 사용허가를 받았다면" -/
  f3 : w.usePermitDate = some 19960516

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide),
    ActualOwner.reclaimed hf.f2 19960516 hf.f3 (by rw [hf.f1]; decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19960601
    holding := some .reclaimer
    usePermitDate := some 19960516 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C98Du14549
