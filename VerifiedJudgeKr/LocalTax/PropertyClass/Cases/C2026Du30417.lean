import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2026-07-09 선고 2026두30417 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-07-09_2026두30417.md` (sha256 `b5ae01367a3f57bd…`).
문장 대장: `docs/ltx106/ledger/2026두30417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2026Du30417

namespace I1

/-!
## 쟁점 2026두30417-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s25] 원문: "이 사건 토지는 지방세법 제106조 제1항 제3호 (사)목 및 구 지방세법 시행령 제102조 제7항 제5호에서 정한 분리과세대상 토지에 해당하지 않는다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: supply_by_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2021. 5. 10. 대금 납부를 완료하고, 같은 날 위와 같이 매수한 토지에 관한 소유권이전등기를 마쳤다" -/
  f1 : w.buyerAcqDate = some 20210510
  /-- [s25] 원문: "2021년 과세기준일인 2021. 6. 1." -/
  f2 : w.taxDate = 20210601

theorem holding (w : World) (hf : Findings w) : ¬ SepIndustrialWindow w := by
  exact fun h => h ⟨20210510, hf.f1, by rw [hf.f2]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    buyerAcqDate := some 20210510
    taxDate := 20210601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2026두30417-2 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s35] 원문: "이 사건 토지는 공장용 건축물의 부속토지에 해당하지 않으므로 이에 대해서는 분리과세를 적용할 수 없고"

이 판결이 스스로 세운 법리로 증명함: permit_at_base_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "원고가 2022. 11. 2. 공장 건축허가를 받은 사실" -/
  f1 : w.permitDate = some 20221102
  /-- [s35] 원문: "해당 과세기준일인 2022. 6. 1." -/
  f2 : w.taxDate = 20220601

theorem holding (w : World) (hf : Findings w) : ¬ w.completed → ¬ BuildingExists w := by
  intro hc h
  rcases h with h | ⟨⟨p, hp, hle⟩, _⟩
  · exact hc h
  · rw [hf.f1] at hp; injection hp with hp; subst hp
    rw [hf.f2] at hle; exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitDate := some 20221102
    taxDate := 20220601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyClass.Cases.C2026Du30417
