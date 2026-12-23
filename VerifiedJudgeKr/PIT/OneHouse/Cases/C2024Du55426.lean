import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2025-02-13 선고 2024두55426 (양도소득세경정거부처분취소[주택의 양도가 ‘일시적 2주택 비과세 특례’의 적용대상인지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2024두55426.md` (sha256 `205ae32278836395…`).
문장 대장: `docs/pit_onehouse/ledger/2024두55426.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2024Du55426

namespace I1

/-!
## 쟁점 2024두55426-1 — 옛 검증용(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s16] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: temp_one_house_text
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2021. 12. 8. 법률 제18578호로 개정되기 전의 것) 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 18578
  /-- [m1] 원문: "구 소득세법 시행령(2022. 5. 31. 대통령령 제32654호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 32654
  /-- [s14] 원문: "그 후 2021. 11. 26. 이 사건 ㉡주택을 양도한 사실" -/
  f3 : w.transfer = some 20211126
  /-- [s14] 원문: "2017. 4. 20. 이 사건 ㉡주택을 각각 취득함으로써" -/
  f4 : w.acquired = some 20170420
  /-- [s14] 원문: "이 사건 ㉡주택을 양도한 사실" -/
  f5 : w.subject = .house
  /-- [s14] 원문: "부부인 원고들이 2015. 12. 7. 이 사건 ㉠주택을, 2017. 4. 20. 이 사건 ㉡주택을 각각 취득함으로써 2주택을 보유하다가 2019. 4. 19. 이 사건 ㉢주택을 취득하여 1세대 3주택이 된 사실, 2021. 1. 13. 이 사건 ㉠주택을 처분하여 다시 1세대 2주택이 되었고" -/
  f6 : w.others = [{ acquired := some 20151207, disposed := some 20210113 }, { acquired := some 20190419 }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  have ho := hf.f6
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { acquired := some 20190419 }
  · refine ⟨by simp [ho], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    · intro o' ho' hc
      simp [ho] at ho'
      rcases ho' with rfl | rfl
      · simp [Counts, Holding.heldAt, hf.f3] at hc
      · rfl
  · rintro (⟨_, a, t, ha, _, _, hs, _⟩ | ⟨h, _⟩ | ⟨_, h | h⟩)
    · simp at ha
      subst ha
      have h1 := hs { acquired := some 20151207, disposed := some 20210113 } (by simp [ho])
      simp [InHousehold, IsHouse, Holding.heldAt] at h1
    · simp at h
    · simp [MarriageOk] at h
    · simp [MergeOk] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 18578
    decreeBefore := some 32654
    transfer := some 20211126
    acquired := some 20170420
    others := [{ acquired := some 20151207, disposed := some 20210113 }, { acquired := some 20190419 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2024Du55426
