import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 부산고등법원 2024-08-30 선고 2024누20314 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/하급심/부산고등법원_2024-08-30_2024누20314.md` (sha256 `63a19ab1c8ebc31a…`).
문장 대장: `docs/pit_onehouse/ledger/2024누20314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2024Nu20314

namespace I1

/-!
## 쟁점 2024누20314-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s46] 원문: "조항이 적용되지 않는다고 할 것이므로, 이를 전제로 한 피고의 이 사건 각 처분은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s17] 원문: "구 소득세법 시행령(2022. 5. 31. 대통령령 제32654호로 개정되기 전의 것" -/
  f2 : w.decreeBefore = some 32654
  /-- [s16] 원문: "2021. 11. 26. 소외 2 앞으로 소유권이전등기를 마쳐 준 다음" -/
  f3 : w.transfer = some 20211126
  /-- [s14] 원문: "원고들은 2019. 4. 19. 부산 강서구 (주소 3 생략)(이하 ‘이 사건 ㉢주택’이라 한다) 중 각 1/2 지분에 관하여 소유권이전등기를 마쳤고" -/
  f4 : ∃ a d, w.others = [{ acquired := a, disposed := d }, { acquired := some 20190419 }]
  /-- [s11] 원문: "원고 1은 2015. 12. 7. 부산 강서구 (주소 1 생략)(이하 ‘이 사건 ㉠주택’이라 한다)에 관하여 소유권이전등기를 마쳤다" -/
  f5 : ∃ o, o ∈ w.others ∧ o.acquired = some 20151207
  /-- [s15] 원문: "2021. 1. 13. 소외 1 앞으로 소유권이전등기를 마쳐 주었다" -/
  f6 : ∀ o, o ∈ w.others → o.acquired = some 20151207 → o.disposed = some 20210113
  /-- [s12] 원문: "원고 1은 2017. 4. 20. 부산 강서구 (주소 2 생략)(이하 ‘이 사건 ㉡주택’이라 한다)에 관하여 소유권이전등기를 마친 뒤" -/
  f7 : w.acquired = some 20170420
  /-- [s16] 원문: "이 사건 ㉡주택을 매도하고" -/
  f8 : w.subject = .house

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨a, d, ho⟩ := hf.f4
  obtain ⟨o, hm, hacq⟩ := hf.f5
  have hd := hf.f6 o hm hacq
  simp [ho] at hm
  rcases hm with rfl | rfl
  · simp at hacq hd
    subst hacq
    subst hd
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
  · simp at hacq

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 32654
    transfer := some 20211126
    acquired := some 20170420
    others := [{ acquired := some 20151207, disposed := some 20210113 }, { acquired := some 20190419 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨some 20151207, some 20210113, ?_⟩, ⟨{ acquired := some 20151207, disposed := some 20210113 }, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2024Nu20314
