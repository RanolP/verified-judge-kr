import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-07-10 선고 97누13306 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누13306.md` (sha256 `96b52b543f2240bb…`).
문장 대장: `docs/pit_onehouse/ledger/97누13306.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu13306

namespace I1

/-!
## 쟁점 97누13306-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "원고가 1세대 2주택을 보유한 것임을 전제로 한 이 사건 부과처분은 위법하다 하여 이를 취소하였는바, 원심의 이와 같은 조치는 위 구 소득세법시행령 규정 내용에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: co_heir_house_sold
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "1994. 12. 23. 소외 1 등과 함께 이 사건 주택을 매도하였는데" -/
  f3 : w.subject = .house
  /-- [s9] 원문: "원고는 1984. 4. 4. 부친의 사망으로 모친인 소외 1 및 동생인 소외 2와 함께 이 사건 주택의 각 3분의 1지분을 상속한 후" -/
  f4 : w.acquired = some 19840404
  /-- [s9] 원문: "1993. 8. 10. 다른 주택을 취득하고" -/
  f5 : w.others = [{ acquired := some 19930810 }]
  /-- [s9] 원문: "상속지분이 원고, 소외 1 및 소외 2가 동일하나, 소외 1만이 이 사건 주택에 거주한 이상" -/
  f6 : ∃ a b c d e g, w.coHeirs = [{ share := 1, self := true, resident := false, headHeir := a, eldest := b }, { share := 1, self := false, resident := true, headHeir := c, eldest := d }, { share := 1, self := false, resident := false, headHeir := e, eldest := g }]
  /-- [s9] 원문: "1994. 12. 23. 소외 1 등과 함께 이 사건 주택을 매도하였는데" -/
  f7 : ∀ t, w.transfer = some t → 19941223 ≤ t

theorem holding (w : World) (hf : Findings w) : DeemedOwnerOther w := by
  obtain ⟨a, b, c, d, e, g, hl⟩ := hf.f6
  refine ⟨?_, ?_, hf.f3, { share := 1, self := false, resident := true, headHeir := c, eldest := d }, ⟨⟨by simp [hl], ?_⟩, Or.inr (Or.inl ⟨rfl, ?_⟩)⟩, rfl⟩
  · simp only [On, hf.f2]
    split
    · next n t h1 h2 => cases h1; exact ⟨by decide, Nat.le_trans (by decide) (hf.f7 _ h2)⟩
    · next n h1 h2 => cases h1; decide
    · next h1 _ => cases h1
    · next h1 _ => cases h1
  · simp only [Off, hf.f2]
    split
    · next n t h1 h2 => cases h1; exact Or.inl (by decide)
    · next n h1 h2 => cases h1; decide
    · next h1 _ => cases h1
    · next h1 _ => cases h1
  · intro k hk
    simp [hl] at hk
    rcases hk with h | h | h <;> subst h <;> simp
  · intro k hk hr
    have hm := hk.1
    simp [hl] at hm
    rcases hm with h | h | h <;> subst h <;> simp_all

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19840404
    others := [{ acquired := some 19930810 }]
    coHeirs := [{ share := 1, self := true, resident := false, headHeir := false, eldest := false }, { share := 1, self := false, resident := true, headHeir := false, eldest := true }, { share := 1, self := false, resident := false, headHeir := false, eldest := false }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu13306
