import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2006-01-26 선고 2005두8740 (퇴직급여환수처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2006-01-26_2005두8740.md` (sha256 `282e1b69e1dd14d2…`).
원심: 서울고등법원 2005-06-22 선고 2004누20820, precedent-kr `일반행정/하급심/서울고등법원_2005-06-22_2004누20820.md` (sha256 `7acf7d017a46677f…`).
문장 대장: `docs/opens65/ledger/2005두8740.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2005Du8740

namespace I1

/-!
## 쟁점 2005두8740-1 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s8] 원문: "이 사건 퇴직급여환수처분이 적법하다고 본 결론에 있어서는 옳다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: concurrent_crimes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2005-06-22 선고 2004누20820 · a16] 원문: "원고는 1965. 9. 30. 공무원에 임용된 후"
  상급심에서 파기·배척되지 않음: 상고이유는 경합범에 하나의 형이 선고된 경우의 해석을 다투었고, 이 경위 사실은 다툼 없거나 증거로 인정된 것으로 대법원이 파기하지 않았다. -/
  f1 : w.scheme = some .civil
  /-- [원심 서울고등법원 2005-06-22 선고 2004누20820 · a74] 원문: "피고는 원고가 재직 중의 사유로 금고 이상의 형을 선고받아 그 판결이 확정되었다는 이유로"
  상급심에서 파기·배척되지 않음: 상고이유는 경합범에 하나의 형이 선고된 경우의 해석을 다투었고, 이 경위 사실은 다툼 없거나 증거로 인정된 것으로 대법원이 파기하지 않았다. -/
  f2 : w.reason = some .sentence
  /-- [s8] 원문: "징역 8월을 선고받은 이 사건에서" -/
  f3 : w.penalty = some .imprisonment
  /-- [원심 서울고등법원 2005-06-22 선고 2004누20820 · a20] 원문: "2002. 10. 17. 부산고등법원 2002노587호 사건에서 항소기각 판결을 받았고, 그 판결은 8일 후 그대로 확정되었다"
  상급심에서 파기·배척되지 않음: 상고이유는 경합범에 하나의 형이 선고된 경우의 해석을 다투었고, 이 경위 사실은 다툼 없거나 증거로 인정된 것으로 대법원이 파기하지 않았다. -/
  f4 : w.finalOn = some 20021025
  /-- [s8] 원문: "원고가 재직 중 및 퇴직 후의 공직선거 및 선거부정방지법 위반죄에 대하여" -/
  f5 : ∃ cs, w.crimes = some cs ∧ (∃ c ∈ cs, c.time = .inService) ∧ (∃ c ∈ cs, c.time = .afterExit)
  /-- [원심 서울고등법원 2005-06-22 선고 2004누20820 · a74] 원문: "퇴직수당 일시금의 1/2에 해당하는 29,582,510원과 2002. 4.경부터 2004. 1.경까지 지급된 퇴직연금액의 1/2에 해당하는 18,118,170원(합계 47,700,680원)의 퇴직급여환수처분"
  상급심에서 파기·배척되지 않음: 상고이유는 경합범에 하나의 형이 선고된 경우의 해석을 다투었고, 이 경위 사실은 다툼 없거나 증거로 인정된 것으로 대법원이 파기하지 않았다. -/
  f6 : w.part = some .whole
  /-- [원심 서울고등법원 2005-06-22 선고 2004누20820 · a17] 원문: "같은 달 20일 피고로부터 퇴직수당 59,165,030원을 일시금으로 수령하고"
  상급심에서 파기·배척되지 않음: 상고이유는 경합범에 하나의 형이 선고된 경우의 해석을 다투었고, 이 경위 사실은 다툼 없거나 증거로 인정된 것으로 대법원이 파기하지 않았다. -/
  f7 : w.pay = some .lump ∧ w.dueFrom = some 200203 ∧ w.dueTo = some (.until_ 200203)

theorem holding (w : World) (hf : Findings w) : Ground w .old ∧ ReducedThroughout w := by
  obtain ⟨cs, hc, ⟨c, hm, ht⟩, _⟩ := hf.f5
  have hg : Governs w .civil := Or.inl ⟨hf.f6, hf.f1⟩
  have hs : SentenceGround w .old :=
    ⟨hf.f3, Or.inr ⟨_, hf.f4⟩, ⟨cs, hc, c, hm, by simp [InService, ReachesPart, ht, hf.f6], fun h => by cases h⟩, Or.inl hg⟩
  refine ⟨Or.inl ⟨hf.f2, hs⟩, ⟨200203, ⟨_, hf.f7.2.1, Nat.le_refl _⟩, Or.inr ⟨_, hf.f7.2.2, Nat.le_refl _⟩⟩, ?_⟩
  rintro m ⟨_, h | ⟨b, hb, hmb⟩⟩
  · rw [hf.f7.2.2] at h; cases h
  · rw [hf.f7.2.2] at hb; cases hb
    exact Or.inr ⟨Or.inl hg, Or.inl ⟨hf.f2, Or.inr ⟨hf.f7.1, Or.inr ⟨_, hf.f4⟩⟩,
      Or.inl ⟨Nat.lt_of_le_of_lt hmb (by decide), hs, Or.inl ⟨_, hf.f4, by decide⟩⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 20021025
    crimes := some [⟨.inService, .intent, false⟩, ⟨.afterExit, .intent, false⟩]
    part := some .whole
    pay := some .lump
    dueFrom := some 200203
    dueTo := some (.until_ 200203) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2005Du8740
