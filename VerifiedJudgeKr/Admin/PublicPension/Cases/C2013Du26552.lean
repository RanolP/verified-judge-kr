import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2014-04-24 선고 2013두26552 (급여제한및환수처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-04-24_2013두26552.md` (sha256 `bfd67e8e818cb36e…`).
문장 대장: `docs/opens65/ledger/2013두26552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2013Du26552

namespace I1

/-!
## 쟁점 2013두26552-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 있다
[s18] 원문: "신법 시행일 이후인 2010. 1.분부터 퇴직연금을 감액하여 지급하기로 한 이 사건 급여제한처분이 위법하다고 판단하고 말았으니, 이러한 원심의 판단에는 법률불소급의 원칙 및 공무원연금법에 의한 퇴직연금수급권의 이행기에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: installments_after_2010
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국가공무원으로 재직하다가 2009. 4. 30. 명예퇴직한" -/
  f1 : w.scheme = some .civil ∧ w.exit = some (.actual 20090430)
  /-- [s11] 원문: "국가공무원으로 재직하다가 2009. 4. 30. 명예퇴직한" -/
  f2 : ∃ h, w.hiredOn = some h ∧ h < 20090430
  /-- [s11] 원문: "2009. 4. 29. 피해자 소외인을 협박하고, 위 피해자를 때려 약 2주간의 치료를 요하는 상해를 가하였다" -/
  f3 : w.crimes = some [⟨.dated 20090429 20090429, .intent, false⟩, ⟨.dated 20090429 20090429, .intent, false⟩]
  /-- [s11] 원문: "징역 6월, 집행유예 2년의 판결을 선고받고" -/
  f4 : w.penalty = some .imprisonment
  /-- [s11] 원문: "같은 해 8. 19. 위 판결이 확정된" -/
  f5 : w.finalOn = some 20090819
  /-- [s14] 원문: "2010. 1.분부터 퇴직연금을 1/2로 감액하여 지급한다는 내용의 급여제한처분" -/
  f6 : w.pay = some .pension ∧ w.part = some .whole ∧ w.dueFrom = some 201001 ∧ w.dueTo = some .onward
  /-- [s16] 원문: "원고에 대한 이 사건 급여제한처분은 퇴직연금수급권의 기초가 되는 급여의 사유가 이미 발생한 후에" -/
  f7 : w.reason = some .sentence

theorem holding (w : World) (hf : Findings w) : ReducedThroughout w := by
  obtain ⟨h, hh, hlt⟩ := hf.f2
  refine reducedThroughout_new w hf.f7 (Or.inl (Or.inl ⟨hf.f6.2.1, hf.f1.1⟩)) hf.f6.1 hf.f5 hf.f6.2.2.1 (by decide) (by decide) (Or.inl hf.f6.2.2.2) ?_
  refine ⟨hf.f4, Or.inr ⟨_, hf.f5⟩, ⟨_, hf.f3, ⟨.dated 20090429 20090429, .intent, false⟩, by simp, ?_, fun _ => by simp [ExemptNegligence]⟩, Or.inl (Or.inl ⟨hf.f6.2.1, hf.f1.1⟩)⟩
  exact ⟨⟨h, hh, Nat.le_of_lt_succ hlt⟩, ⟨_, hf.f1.2, by decide⟩, Or.inl hf.f6.2.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    exit := some (.actual 20090430)
    hiredOn := some 20000101
    crimes := some [⟨.dated 20090429 20090429, .intent, false⟩, ⟨.dated 20090429 20090429, .intent, false⟩]
    penalty := some .imprisonment
    finalOn := some 20090819
    pay := some .pension
    part := some .whole
    dueFrom := some 201001
    dueTo := some .onward
    reason := some .sentence }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2013Du26552
