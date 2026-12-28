import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울고등법원 1994-12-02 선고 94구20503 (퇴직급여환수금부과처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_1994-12-02_94구20503.md` (sha256 `17ee8a28d1f58c20…`).
문장 대장: `docs/opens65/ledger/94구20503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C94Gu20503

namespace I1

/-!
## 쟁점 94구20503-1 — 검증용(사후 검증)

법원의 결론: 문제된 급여분을 감액할 수 있다
[s31] 원문: "초과하여 지급된 퇴직급여액에 대하여는 피고가 이를 환수하는 처분을 할 수 있다고 보아야 할 것이니"

이 판결이 스스로 세운 법리로 증명함: refund_after_final, service_related_or_not
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "기능직 10급 공무원으로 재직하다가 1991.9.17. 퇴직하였고" -/
  f1 : w.scheme = some .civil
  /-- [s10] 원문: "그 재직기간에 상응하는 퇴직급여 전액을 수령하였다" -/
  f2 : w.part = some .whole
  /-- [s14] 원문: "“공무원이었던 자가 재직중의 사유로 금고 이상의 형을 받은 경우”" -/
  f3 : w.reason = some .sentence
  /-- [s12] 원문: "징역 1년에 집행유예 2년의 형을 선고받아" -/
  f4 : w.penalty = some .imprisonment
  /-- [s12] 원문: "1992.6.15. 서울지방법원 동부지원에서 징역 1년에 집행유예 2년의 형을 선고받아 같은 달 23. 확정되었다" -/
  f5 : w.finalOn = some 19920623
  /-- [s12] 원문: "구청에 재직중이던 1988.1.25.부터 1991.2.12.까지 15회에 걸쳐 피해자인 소외 백옥자로부터 합계 금 9,706,953원을 교부받아 이를 편취하였다는 내용의 사기피고사건" -/
  f6 : w.crimes = some [⟨.inService, .intent, false⟩]
  /-- [s10] 원문: "같은 해 10.29. 그 재직기간에 상응하는 퇴직급여 전액을 수령하였다" -/
  f7 : w.pay = some .lump
  /-- [s14] 원문: "1991.10.29.에 원고가 이미 지급받은 퇴직급여액" -/
  f8 : w.dueFrom = some 199110
  /-- [s14] 원문: "1991.10.29.에 원고가 이미 지급받은 퇴직급여액" -/
  f9 : w.dueTo = some (.until_ 199110)

theorem holding (w : World) (hf : Findings w) : ReducedThroughout w := by
  refine ⟨⟨199110, ⟨199110, hf.f8, Nat.le_refl _⟩, Or.inr ⟨199110, hf.f9, Nat.le_refl _⟩⟩, ?_⟩
  rintro m ⟨_, hto⟩
  have hm : m ≤ 199110 := by
    rcases hto with h | ⟨b, hb, h⟩
    · rw [hf.f9] at h; cases h
    · rw [hf.f9] at hb; cases hb; exact h
  have hs : SentenceGround w .old :=
    ⟨hf.f4, Or.inr ⟨_, hf.f5⟩, ⟨_, hf.f6, _, List.mem_singleton.mpr rfl, Or.inl hf.f2, fun h => by cases h⟩, Or.inl (Or.inl ⟨hf.f2, hf.f1⟩)⟩
  exact Or.inr ⟨Or.inl (Or.inl ⟨hf.f2, hf.f1⟩), Or.inl ⟨hf.f3, Or.inr ⟨hf.f7, Or.inr ⟨_, hf.f5⟩⟩,
    Or.inl ⟨Nat.lt_of_le_of_lt hm (by decide), hs, Or.inl ⟨_, hf.f5, by decide⟩⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    part := some .whole
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 19920623
    crimes := some [⟨.inService, .intent, false⟩]
    pay := some .lump
    dueFrom := some 199110
    dueTo := some (.until_ 199110) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C94Gu20503
