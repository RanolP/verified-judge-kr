import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2026-09-23 선고 2026두30895 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-09-23_2026두30895.md` (sha256 `a30a1396bd4f669c…`).
제1심: 대전지방법원 2025-10-22 선고 2025구합200664, precedent-kr `세무/하급심/대전지방법원_2025-10-22_2025구합200664.md` (sha256 `aa20adadbc0462bb…`).
문장 대장: `docs/pit104/ledger/2026두30895.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2026Du30895

namespace I1

/-!
## 쟁점 2026두30895-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s18] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 소득세법 시행령 제167조의10 제1항 제3호에 따른 양도소득세 중과세율 적용제외사유 및 구 소득세법 제95조 제2항 단서 표 2에 따른 장기보유 특별공제율에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: forced_move_other_city
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b19] 원문: "조정대상지역 2주택 보유자로 다주택 중과대상(기본세율+20%)에 해당"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f1 : w.applied = .multiHouse 2
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b11] 원문: "안산시는 당시 구 주택법"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.inRegulatedArea = some true
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b34] 원문: "조정대상지역 내에 제1, 2부동산을 보유한 상태에서 제1부동산을 매도하였으므로"
  상급심이 수긍함: [s18] "원심의 판단에 상고이유 주장과 같이" -/
  f3 : w.houses = some 2
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b14] 원문: "원고는 제1부동산 양도 후인 2021. 11. 30."
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f4 : w.asset = .realEstate
  /-- [s16] 원문: "제1 부동산 중 주택 부분의 양도" -/
  f5 : w.housing = true
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b11] 원문: "2021. 4. 30. 주식회사 △△△에 제1토지와 그 지상 건물(이하 ’제1부동산‘이라 한다) 및 제2토지와 그 지상 건물(이하 ’제2부동산‘이라 한다)을 모두 매도하였고, 2021. 9. 17. 제1부동산에 대하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f6 : ∃ t, w.transferDate = some t ∧ 20210430 ≤ t ∧ t ≤ 20210917
  /-- [제1심 대전지방법원 2025-10-22 선고 2025구합200664 · b10] 원문: "안산시 단원구 ○○동 (지번 1 생략) 대 222.7㎡(이하 ‘제1토지’라 한다) 및 같은 동 (지번 2 생략) 대 231.3㎡(이하 ‘제2토지’라 한다)"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f7 : w.otherCity = some false

theorem holding (w : World) (hf : Findings w) : Applies w ∧ ¬ ForcedMoveTwoHouses w := by
  obtain ⟨t, ht, h1, h2⟩ := hf.f6
  refine ⟨(applies_multiHouse hf.f1).mpr ⟨hf.f4, hf.f5, 2, t, hf.f3, ht, Or.inr ⟨rfl, Or.inr ⟨Nat.le_trans (by decide) h1, hf.f2⟩⟩, Nat.le_add_right _ _⟩, fun h => ?_⟩
  have h3 := h.1
  rw [hf.f7] at h3
  cases h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 2
    inRegulatedArea := some true
    houses := some 2
    asset := .realEstate
    housing := true
    transferDate := some 20210430
    otherCity := some false }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], ⟨20210430, rfl, by decide, by decide⟩, by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2026Du30895
