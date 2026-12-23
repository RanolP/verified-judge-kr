import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2009-06-25 선고 2008구단17182 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2009-06-25_2008구단17182.md` (sha256 `ea1e8a2ca82c0cf7…`).
문장 대장: `docs/pit_onehouse/ledger/2008구단17182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008GuDan17182

namespace I1

/-!
## 쟁점 2008구단17182-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s81] 원문: "소외인은 생계를 같이 한다고 볼 수 없어 독립된 세대로 보아야 할 것이므로 이와 다른 전제에서 한 피고의 이 사건 처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 소득세법 시행령(2008. 2. 22. 대통령령 제20618호로 개정되기 전의 것) 제154조" -/
  f2 : w.decreeBefore = some 20618
  /-- [s11] 원문: "2006. 5. 17. 550,000,000원에 양도하고" -/
  f3 : w.transfer = some 20060517
  /-- [s10] 원문: "원고는 1999. 11. 29. 서울 서초구 잠원동 58-22 신반포아파트" -/
  f4 : w.acquired = some 19991129
  /-- [s11] 원문: "(이하 ‘이 사건 아파트’라 한다)를 185,000,000원에 취득하여, 2006. 5. 17. 550,000,000원에 양도하고" -/
  f5 : w.subject = .house ∧ w.apartment = true
  /-- [s10] 원문: "서울 서초구 잠원동 58-22 신반포아파트" -/
  f6 : w.inResArea = true
  /-- [s11] 원문: "2006. 5. 17. 550,000,000원에 양도하고" -/
  f7 : w.price = some 550000000
  /-- [s13] 원문: "소외인은 2000. 6.부터 서울 서초구 잠원동 58-16 신반포아파트" -/
  f8 : ∃ a ow, w.others = [{ owner := ow, acquired := some a }] ∧ 20000601 ≤ a ∧ a ≤ 20000630
  /-- [s12] 원문: "원고가 이 사건 아파트를 양도할 당시 같이 거주하던 원고의 동생" -/
  f9 : ∀ o, o ∈ w.others → o.owner = .family

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s76] 원문: "소외인이 비록 동일한 이 사건 아파트에서 거주하였다고 하더라도 생계를 달리하는 것으로 각각 독립된 세대를 구성하는 것으로 보아야 할 것이다" -/
  a1 : ∀ o, o ∈ w.others → ¬ w.coLiving o

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Single w := by
  obtain ⟨a, ow, ho, _, _⟩ := hf.f8
  apply single_of_alone
  intro o hmem hc
  have h9 := hf.f9 o hmem
  have h1 := ha.a1 o hmem
  rcases hc.1 with h | h | h
  · rw [h9] at h
    cases h
  · rw [h9] at h
    cases h
  · exact h1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 20618
    transfer := some 20060517
    acquired := some 19991129
    apartment := true
    inResArea := true
    price := some 550000000
    others := [{ owner := .family, acquired := some 20000615 }]
    coLiving := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ⟨20000615, .family, ?_, ?_, ?_⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2008GuDan17182
