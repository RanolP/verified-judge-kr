import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2013-11-14 선고 2013두12782 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-14_2013두12782.md` (sha256 `100f6f791dd49b44…`).
문장 대장: `docs/pit_onehouse/ledger/2013두12782.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2013Du12782

namespace I1

/-!
## 쟁점 2013두12782-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s11] 원문: "이를 이미 양도된 주택의 부수토지로서 양도소득세 비과세 대상에 해당하는 것이라고 할 수는 없다"

**미증명** (no_facts): 양도일(또는 그것이 2000. 1. 1. 이후라는 사실)을 말하는 구절이 없다. 규칙 RemnantOk는 영 제16664호(2000. 1. 1. 이후 양도분) 전 양도분의 기한을 확인하지 못해 제한 없이 두었는데, 판결문에는 수용일·양도일의 날짜가 없고 '2년 이상이 경과한 후'라는 간격만 있어 그 구간(Off w 16664 20000101)을 배제할 수 없다. 그 구간이 아니라면 과세 결론이 나온다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 1. 30. 법률 제9346호로 개정되기 전의 것) 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 9346
  /-- [m1] 원문: "구 소득세법 시행령(2009. 2. 4. 대통령령 제21301호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 21301
  /-- [s10] 원문: "이 사건 토지는 이 사건 주택이 수용된 때로부터 2년 이상이 경과한 후에 양도되었음이 분명하다" -/
  f3 : w.subject = .land
  /-- [s10] 원문: "이 사건 토지는 이 사건 주택이 수용된 때로부터 2년 이상이 경과한 후에 양도되었음이 분명하다" -/
  f4 : ∃ x t, w.takenOn = some x ∧ w.transfer = some t ∧ x + 20000 < t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Off w 16664 20000101 ∨ ¬ SubjectOk w := by
  obtain ⟨x, t, hx, ht, hlt⟩ := hf.f4
  by_cases h : Off w 16664 20000101
  · exact Or.inl h
  · refine Or.inr ?_
    intro hs
    simp only [SubjectOk, hf.f3, RemnantOk, hx] at hs
    rcases hs.2 with h1 | ⟨t', ⟨ht', h2⟩ | ⟨hn, _⟩⟩
    · exact h h1
    · have he : t' = t := by
        rw [ht] at ht'
        exact (Option.some.inj ht').symm
      subst he
      simp only [On, Off, plusYears, hf.f2, ht'] at h2
      rcases h2 with ⟨_, _, h3⟩ | ⟨⟨h4, _⟩, _⟩
      · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h3)
      · exact absurd h4 (by decide)
    · rw [ht] at hn
      cases hn

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9346
    decreeBefore := some 21301
    subject := .land
    takenOn := some 20050101
    transfer := some 20080101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2013Du12782
