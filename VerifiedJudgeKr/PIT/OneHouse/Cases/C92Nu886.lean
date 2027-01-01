import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-04-28 선고 92누886 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_92누886.md` (sha256 `f1243b54a2e75974…`).
문장 대장: `docs/pit_onehouse/ledger/92누886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu886

namespace I1

/-!
## 쟁점 92누886-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s8] 원문: "원고의 이 사건 주택의 양도가 소득세법이 비과세 대상으로 정한 1세대 1주택의 양도에 해당한다고는 할 수 없다 할 것이므로 이 사건 과세처분은 적법하다고 판단하였는바 기록에 의하여 살펴보면 원심의 위와 같은 사실인정과 판단은 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: inherit_after_one_house, share_counts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s8] 원문: "1990.3.8. 이를 소외 1에게 양도한 데 대하여" -/
  f2 : w.transfer = some 19900308
  /-- [s8] 원문: "대지 및 그 지상주택건물 중 1/18지분에 관하여 1982.2.1. 망 소외 2로부터 원고 앞으로 상속을 원인으로 한 소유권이전등기가 경료되었다가 1990.4.19. 소외 3 앞으로 1990.4.16.자 매매를 원인으로 한 소유권이전등기가 경료된 사실이 인정되고" -/
  f3 : ∃ a d, a ≤ 19820201 ∧ 19900416 ≤ d ∧ w.others = [{ how := .inherited, partShare := true, acquired := some a, disposed := some d }]
  /-- [s8] 원문: "원고가 1983.5.3. 서울 동대문구 (주소 1 생략) 대지 및 그 지상 주택(이하 이 사건 주택이라 한다)을 취득하여" -/
  f4 : w.acquired = some 19830503
  /-- [s8] 원문: "대지 및 그 지상 주택(이하 이 사건 주택이라 한다)을 취득하여 그 무렵 이에 입주하여 거주하다가 1990.3.8. 이를 소외 1에게 양도한 데 대하여" -/
  f5 : w.subject = .house
  /-- [s8] 원문: "대지 및 그 지상 주택(이하 이 사건 주택이라 한다)을 취득하여 그 무렵 이에 입주하여 거주하다가 1990.3.8. 이를 소외 1에게 양도한 데 대하여" -/
  f6 : w.rebuilt = false

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨a, d, ha1, hd, ho⟩ := hf.f3
  have hE : ¬ Earlier w a := by
    rintro ⟨b, hb | ⟨hb, _⟩, hle⟩
    · rw [hf.f4] at hb
      cases hb
      exact absurd (Nat.le_trans hle ha1) (by decide)
    · simp [hf.f6] at hb
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .inherited, partShare := true, acquired := some a, disposed := some d }
  · refine ⟨by simp [ho], ⟨Or.inl rfl, by simp [IsHouse], ?_⟩, ?_⟩
    · intro t ht
      rw [hf.f2] at ht
      cases ht
      exact ⟨Nat.le_trans ha1 (by decide), Nat.lt_of_lt_of_le (by decide) hd⟩
    · intro o' ho' _
      simpa [ho] using ho'
  · rintro (⟨_, b, t, hb, _, he, _⟩ | h | ⟨_, h | h⟩)
    · simp at hb
      subst hb
      exact hE he
    · simp [SpecialOk, On, hf.f1, hf.f2, hE] at h
    · simp [MarriageOk] at h
    · simp [MergeOk] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19900308
    acquired := some 19830503
    others := [{ how := .inherited, partShare := true, acquired := some 19820201, disposed := some 19900419 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨19820201, 19900419, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu886
