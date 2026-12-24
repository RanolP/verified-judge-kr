import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2000-12-08 선고 98두11458 (지방세부과처분취소및부당이득금반환)

원문: precedent-kr `세무/대법원/대법원_2000-12-08_98두11458.md` (sha256 `39fb4147731a7fc0…`).
문장 대장: `docs/prop107/ledger/98두11458.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C98Du11458

namespace I2

/-!
## 쟁점 98두11458-2 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s16] 원문: "원고가 이 사건 건물의 재산세 납세의무자라고 본 원심의 판단은 결론에 있어서 정당하고"

이 판결이 스스로 세운 법리로 증명함: cancel_relative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1997년도 재산세 과세기준일인 1997. 5. 1." -/
  f1 : w.taxDate = 19970501
  /-- [s15] 원문: "매수하고서 1993. 11. 19. 원고 명의로 소유권이전등기를 경료하였는데" -/
  f2 : w.holding = some .purchasedRegistered

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide), ActualOwner.purchased hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19970501
    holding := some .purchasedRegistered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C98Du11458
