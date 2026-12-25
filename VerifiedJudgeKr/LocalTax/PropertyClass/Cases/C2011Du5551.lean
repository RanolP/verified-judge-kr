import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2015-04-16 선고 2011두5551 (종합부동산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-04-16_2011두5551.md` (sha256 `d07b4fd1fc962b8e…`).
원심: 대전고등법원 2011-01-27 선고 2010누1963, precedent-kr `세무/하급심/대전고등법원_2011-01-27_2010누1963.md` (sha256 `003131facf9f045f…`).
제1심: 대전지방법원 2010-08-11 선고 2010구합179, precedent-kr `세무/하급심/대전지방법원_2010-08-11_2010구합179.md` (sha256 `4f57cebdf25a6a12…`).
문장 대장: `docs/ltx106/ledger/2011두5551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2011Du5551

namespace I1

/-!
## 쟁점 2011두5551-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s19] 원문: "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서"

이 판결이 스스로 세운 법리로 증명함: plan_subject
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "도시정비법에 따른 사업시행인가와 건축법에 따른 건축허가를 받았을 뿐" -/
  f1 : w.redevApproval = true
  /-- [s18] 원문: "주택법에 따른 사업계획승인을 받지 않았고" -/
  f2 : w.housingPlanApproved = some false
  /-- [s18] 원문: "상업지역에 위치한 이 사건 토지" -/
  f3 : w.commercialOrSemiResidential = true
  /-- [s18] 원문: "공동주택 112세대" -/
  f4 : w.households = some 112
  /-- [s18] 원문: "주택 외의 시설을 동일건축물로 건설하려는 것" -/
  f5 : w.mixedUseBuilding = true
  /-- [제1심 대전지방법원 2010-08-11 선고 2010구합179 · b28] 원문: "전용면적 : 84.93㎡ 13세대, 84.94㎡ 26세대, 84.97㎡ 13세대, 84.98㎡ 52세대, 148.29㎡ 4세대, 150.28㎡ 4세대"
  상급심이 수긍함: [s19] "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서" -/
  f6 : ∃ m, w.maxUnitM2 = some m ∧ m ≤ 151
  /-- [제1심 대전지방법원 2010-08-11 선고 2010구합179 · b52] 원문: "그 비율이 44.46% 정도"
  상급심이 수긍함: [s19] "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서" -/
  f7 : ∃ r, w.housingRatioBelowPct = some r ∧ r ≤ 45

theorem holding (w : World) (hf : Findings w) : ¬ SepHousing w := by
  intro h
  rcases h with h | ⟨_, h⟩
  · rw [hf.f2] at h
    simp at h
  · obtain ⟨m, hm, hm'⟩ := hf.f6
    obtain ⟨r, hr, hr'⟩ := hf.f7
    exact h ⟨hf.f3, ⟨112, hf.f4, by decide⟩, hf.f5, ⟨m, hm, Nat.le_trans hm' (by decide)⟩, ⟨r, hr, Nat.le_trans hr' (by decide)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    redevApproval := true
    housingPlanApproved := some false
    commercialOrSemiResidential := true
    households := some 112
    mixedUseBuilding := true
    maxUnitM2 := some 151
    housingRatioBelowPct := some 45 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2011Du5551
