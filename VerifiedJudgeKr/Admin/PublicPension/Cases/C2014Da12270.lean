import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2014-06-12 선고 2014다12270 (퇴직급여환수및감액결정무효확인)

원문: precedent-kr `민사/대법원/대법원_2014-06-12_2014다12270.md` (sha256 `dc1791a70395fd2d…`).
문장 대장: `docs/opens65/ledger/2014다12270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2014Da12270

namespace I1

/-!
## 쟁점 2014다12270-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 없다
[s13] 원문: "위 입법의 공백 기간에 이행기가 도래한 퇴직수당과 2009. 4.분부터 2009. 12.분까지의 퇴직연금은 급여를 제한할 근거가 없다"

이 판결이 스스로 세운 법리로 증명함: old_text_expired
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "△△중학교에서 사립학교 교직원으로 재직하던 중" -/
  f1 : w.scheme = some .school
  /-- [s12] 원문: "2009. 4.분부터 2010. 7.분까지 지급한 퇴직연금 중 1/2 상당액을 환수하기로 하는 결정" -/
  f2 : w.part = some .whole
  /-- [s12] 원문: "공무원연금법 및 사립학교교직원 연금법의 해당 조항과 이 사건 부칙조항에 따라 원고에 대하여" -/
  f3 : w.reason = some .sentence
  /-- [s13] 원문: "위 입법의 공백 기간에 이행기가 도래한 퇴직수당과 2009. 4.분부터 2009. 12.분까지의 퇴직연금" -/
  f4 : ∃ a b, w.dueFrom = some a ∧ w.dueTo = some (.until_ b) ∧ 200904 ≤ a ∧ a ≤ b ∧ b ≤ 200912
  /-- [s12] 원문: "제1심 소송 계속 중에 신법 제64조 제1항 제1호, 사립학교교직원 연금법 제42조 제1항과 사립학교교직원 연금법(2009. 12. 31. 법률 제9908호) 부칙 제1조에 대하여 위헌법률심판 제청신청을 하였으나 기각되자, 2013. 6. 12. 위 조항들의 위헌확인을 구하는 헌법소원심판을 청구하였고" -/
  f6 : w.suitStage = some .pending

theorem holding (w : World) (hf : Findings w) : NowhereReduced w := by
  obtain ⟨a, b, ha, hb, h1, h2, h3⟩ := hf.f4
  exact nowhereReduced_2009 w hf.f6 hf.f3 (by simp [Governs, hf.f1, hf.f2]) ha hb (Nat.le_trans (by decide) h1) h2 h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    part := some .whole
    reason := some .sentence
    dueFrom := some 200904
    dueTo := some (.until_ 200912)
    suitStage := some .pending }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다12270-2 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 있다
[s15] 원문: "같은 취지의 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: installments_after_2010, pension_cut_equal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "△△중학교에서 사립학교 교직원으로 재직하던 중" -/
  f1 : w.scheme = some .school
  /-- [s12] 원문: "2009. 4.분부터 2010. 7.분까지 지급한 퇴직연금 중 1/2 상당액을 환수하기로 하는 결정" -/
  f2 : w.part = some .whole
  /-- [s12] 원문: "공무원연금법 및 사립학교교직원 연금법의 해당 조항과 이 사건 부칙조항에 따라 원고에 대하여" -/
  f3 : w.reason = some .sentence
  /-- [s14] 원문: "2010. 1.분 이후의 퇴직연금에 대한 환수결정" -/
  f4 : w.dueFrom = some 201001
  /-- [s12] 원문: "2010. 8.분부터 퇴직연금을 1/2 감액하여 지급한다는 결정" -/
  f5 : w.dueTo = some .onward
  /-- [s14] 원문: "2010. 1.분 이후의 퇴직연금" -/
  f6 : w.pay = some .pension
  /-- [s11] 원문: "징역 10월을 선고받고" -/
  f7 : w.penalty = some .imprisonment
  /-- [s11] 원문: "2009. 3. 12. 위 판결이 확정된 사실" -/
  f8 : w.finalOn = some 20090312
  /-- [s11] 원문: "사립학교 교직원으로 재직하던 중, 2008. 12. 24. 서울중앙지방법원에서 ‘동료교사인 피해자와 말다툼하다가 그의 왼쪽 눈 부분을 때려 실명하게 하였다.’는 범죄사실로" -/
  f9 : w.crimes = some [⟨.inService, .intent, false⟩]
  /-- [s11] 원문: "동료교사인 피해자" -/
  f10 : w.schoolRole = some .teacher

theorem holding (w : World) (hf : Findings w) : ReducedThroughout w := by
  refine reducedThroughout_new w hf.f3 (Or.inr (Or.inl ⟨hf.f2, hf.f1⟩)) hf.f6 hf.f8 hf.f4 (by decide) (by decide) (Or.inl hf.f5) ?_
  refine ⟨hf.f7, Or.inr ⟨_, hf.f8⟩, ⟨_, hf.f9, _, List.mem_singleton.mpr rfl, Or.inl hf.f2, ?_⟩, Or.inr (Or.inr ⟨Or.inl ⟨hf.f2, hf.f1⟩, Or.inl hf.f10⟩)⟩
  intro _ h
  simp [ExemptNegligence] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    part := some .whole
    reason := some .sentence
    dueFrom := some 201001
    dueTo := some .onward
    pay := some .pension
    penalty := some .imprisonment
    finalOn := some 20090312
    crimes := some [⟨.inService, .intent, false⟩]
    schoolRole := some .teacher }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2014Da12270
