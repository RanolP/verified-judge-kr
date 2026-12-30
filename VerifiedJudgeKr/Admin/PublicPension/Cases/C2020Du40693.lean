import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2021-08-12 선고 2020두40693 (퇴직급여환수및제한지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-08-12_2020두40693.md` (sha256 `5d5a820c51c51782…`).
문장 대장: `docs/opens65/ledger/2020두40693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2020Du40693

namespace I1

/-!
## 쟁점 2020두40693-1 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s39] 원문: "이러한 원심의 판단에는 공무원연금법 제65조 제1항 제1호의 해석·적용에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: concurrent_crimes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1978. 11. 4. 경찰공무원으로 임용되어" -/
  f1 : w.hiredOn = some 19781104
  /-- [s9] 원문: "2014. 6. 30. 퇴직하였고" -/
  f2 : w.exit = some (.actual 20140630)
  /-- [s9] 원문: "경찰공무원으로 임용되어 2014. 6. 30. 퇴직하였고, 피고로부터 2014. 7.경 퇴직수당 68,051,530원을 지급받았고" -/
  f3 : w.scheme = some .civil
  /-- [s13] 원문: "‘재직 중의 사유로 금고 이상의 형이 확정된 경우’에 해당한다는 이유로" -/
  f4 : w.reason = some .sentence
  /-- [s10] 원문: "징역 1년, 집행유예 2년 등의 형을 선고받았고" -/
  f5 : w.penalty = some .imprisonment
  /-- [s10] 원문: "위 판결은 2016. 7. 1. 확정되었다" -/
  f6 : w.finalOn = some 20160701
  /-- [s10] 원문: "2011. 7. 7. 자 상해 범죄사실, 2015. 11. 13. 자 폭행치상 범죄사실, 2016. 5. 4. 자 상해 범죄사실" -/
  f7 : w.crimes = some [⟨.dated 20110707 20110707, .intent, false⟩, ⟨.dated 20151113 20151113, .intent, false⟩, ⟨.dated 20160504 20160504, .intent, false⟩]
  /-- [s13] 원문: "원고가 이미 지급받은 퇴직수당 및 퇴직연금액의 1/2에 해당하는 합계 74,948,860원을 환수하고, ② 공무원연금법 제65조 제1항 제1호에 근거하여 원고에게 장래에 지급하여야 하는 퇴직연금액을 1/2 감액하여" -/
  f8 : w.part = some .whole

theorem holding (w : World) (hf : Findings w) : Ground w .amended := by
  refine Or.inl ⟨hf.f4, hf.f5, Or.inr ⟨_, hf.f6⟩, ⟨_, hf.f7, _, List.mem_cons_self _ _, ?_, ?_⟩, Or.inl (Or.inl ⟨hf.f8, hf.f3⟩)⟩
  · exact ⟨⟨_, hf.f1, by decide⟩, ⟨_, hf.f2, by decide⟩, Or.inl hf.f8⟩
  · intro _ h
    simp [ExemptNegligence] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hiredOn := some 19781104
    exit := some (.actual 20140630)
    scheme := some .civil
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 20160701
    crimes := some [⟨.dated 20110707 20110707, .intent, false⟩, ⟨.dated 20151113 20151113, .intent, false⟩, ⟨.dated 20160504 20160504, .intent, false⟩]
    part := some .whole }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2020Du40693
