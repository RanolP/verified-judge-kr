import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2009-09-24 선고 2007다56876 (채무부존재확인등)

원문: precedent-kr `민사/대법원/대법원_2009-09-24_2007다56876.md` (sha256 `69a618b23d7a4822…`).
원심: 서울고등법원 2007-07-11 선고 2006나106417, precedent-kr `민사/하급심/서울고등법원_2007-07-11_2006나106417.md` (sha256 `84ff8e3530475673…`).
문장 대장: `docs/opens65/ledger/2007다56876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2007Da56876

namespace I1

/-!
## 쟁점 2007다56876-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 있다
[s10] 원문: "원고의 전체 재직기간에 대한 퇴직급여의 지급을 제한할 수 있다고 보아, 재임용 후의 재직기간에 대하여만 퇴직급여를 감액할 수 있다는 원고의 주장을 배척하였는바, 이와 같은 원심의 판단은 앞서 본 법리와 기록에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: merged_is_continuous
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사립학교인 ○○○○고등학교 학교장으로 재임용되어 재직기간 합산신청을 하여 근무하다가 퇴직한 사실" -/
  f1 : w.scheme = some .school
  /-- [s10] 원문: "종전에 사립학교 교직원이던 원고가" -/
  f2 : w.part = some (.prior .school)
  /-- [s10] 원문: "학교장으로 재임용되어" -/
  f3 : w.schoolRole = some .teacher
  /-- [s10] 원문: "원고의 재임용 후 재직기간 중의 사유로 인하여 급여제한 사유가 발생하였더라도" -/
  f4 : w.reason = some .sentence
  /-- [s10] 원문: "징역 1년 6월에 집행유예 3년의 형을 선고받아 확정된 사실" -/
  f5 : w.penalty = some .imprisonment
  /-- [원심 서울고등법원 2007-07-11 선고 2006나106417 · a18] 원문: "위 판결이 2005. 7. 6. 확정되었다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했고(a12), 상고심은 재임용 전 기간분까지 감액할 수 있는지만 다루며 원심의 인정사실을 그대로 전제로 상고를 기각했다. -/
  f6 : w.finalOn = some 20050706
  /-- [s10] 원문: "학교장으로 재직하던 중에 저지른 업무상 횡령죄" -/
  f7 : w.crimes = some [⟨.inService, .intent, false⟩]
  /-- [원심 서울고등법원 2007-07-11 선고 2006나106417 · a25] 원문: "2005. 8.부터 월 퇴직연금액의 1/2에 해당하는 금액을 제한 지급하기로 하면서, 원고에게, 이미 지급된 퇴직수당 및 퇴직연금의 1/2에 해당하는 금액 및 환수이자를 반환할 것을 통고하고"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했고(a12), 상고심은 재임용 전 기간분까지 감액할 수 있는지만 다루며 원심의 인정사실을 그대로 전제로 상고를 기각했다. -/
  f8 : w.pay = some .pension ∨ w.pay = some .lump
  /-- [s10] 원문: "2005. 8.부터 퇴직연금을 2분의 1로 감액하기로" -/
  f9 : w.pay = some .pension → w.dueFrom = some 200508
  /-- [원심 서울고등법원 2007-07-11 선고 2006나106417 · a26] 원문: "피고에게 2006. 10. 30. 47,634,130원, 2007. 4. 16. 7,552,500원 합계 55,186,630원을 반환하였다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했고(a12), 상고심은 재임용 전 기간분까지 감액할 수 있는지만 다루며 원심의 인정사실을 그대로 전제로 상고를 기각했다. -/
  f10 : w.pay = some .pension → ∃ b, w.dueTo = some (.until_ b) ∧ 200508 ≤ b ∧ b ≤ 200704
  /-- [원심 서울고등법원 2007-07-11 선고 2006나106417 · a15] 원문: "2004. 12. 30. 퇴직수당으로 76,346,070원을 지급받고"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정했고(a12), 상고심은 원심의 인정사실을 그대로 전제로 상고를 기각했다. -/
  f11 : w.pay = some .lump → w.dueFrom = some 200412 ∧ w.dueTo = some (.until_ 200412)

theorem holding (w : World) (hf : Findings w) : ReducedThroughout w := by
  have hs : SentenceGround w .old :=
    ⟨hf.f5, Or.inr ⟨_, hf.f6⟩, ⟨_, hf.f7, _, List.mem_singleton.mpr rfl, Or.inr ⟨_, hf.f2, Or.inl hf.f1⟩, fun h => by cases h⟩,
      Or.inr (Or.inr ⟨Or.inr hf.f2, Or.inl hf.f3⟩)⟩
  have hg : Governs w .civil ∨ Governs w .school := Or.inr (Or.inr hf.f2)
  rcases hf.f8 with hp | hp
  · obtain ⟨b, hb, h1, h2⟩ := hf.f10 hp
    exact reducedThroughout_old w hf.f4 hg hp hf.f6 (by decide) (hf.f9 hp) (by decide) hb h1 (Nat.lt_of_le_of_lt h2 (by decide)) hs
  · obtain ⟨ha, hb⟩ := hf.f11 hp
    refine ⟨⟨200412, ⟨_, ha, Nat.le_refl _⟩, Or.inr ⟨_, hb, Nat.le_refl _⟩⟩, ?_⟩
    rintro m ⟨_, h | ⟨b, hb', hmb⟩⟩
    · rw [hb] at h; cases h
    · rw [hb] at hb'; cases hb'
      exact Or.inr ⟨hg, Or.inl ⟨hf.f4, Or.inr ⟨hp, Or.inr ⟨_, hf.f6⟩⟩,
        Or.inl ⟨Nat.lt_of_le_of_lt hmb (by decide), hs, Or.inl ⟨_, hf.f6, by decide⟩⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    part := some (.prior .school)
    schoolRole := some .teacher
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 20050706
    crimes := some [⟨.inService, .intent, false⟩]
    pay := some .pension
    dueFrom := some 200508
    dueTo := some (.until_ 200601) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2007Da56876
