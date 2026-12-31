import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2002-05-31 선고 2000두4514 (퇴직급여환수처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2002-05-31_2000두4514.md` (sha256 `32a11eced6582fa4…`).
문장 대장: `docs/opens65/ledger/2000두4514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2000Du4514

namespace I1

/-!
## 쟁점 2000두4514-1 — 보정용

법원의 결론: 급여 전액을 지급하지 않는 사유에 해당하지 않는다(이미 지급한 급여를 환수할 근거도 없다)
[s13] 원문: "퇴직급여 등의 부지급사유에 해당한다는 전제 아래 피고의 이 사건 처분이 모두 적법하다고 한 원심의 판단은 법 제64조 제3항, 제31조 제1항 제2호에 관한 법리를 오해하여 판결 결과에 영향을 끼친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: treason_in_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 공무원으로 근무하다가 1984. 5. 11. 퇴직하여" -/
  f1 : w.exit = some (.actual 19840511)
  /-- [s8] 원문: "1985. 7.경부터 1997. 10.경까지 사이에 저지른 간첩죄 등 국가보안법위반죄로" -/
  f2 : ∃ cs, w.crimes = some cs ∧ ∀ c ∈ cs, ∃ a b, c.time = .dated a b ∧ 19850101 ≤ a
  /-- [s8] 원문: "간첩죄 등 국가보안법위반죄로" -/
  f3 : ∃ cs, w.crimes = some cs ∧ ∃ c ∈ cs, c.treason = true
  /-- [s8] 원문: "징역 10년 및 자격정지 10년의 형을 선고받고" -/
  f4 : w.penalty = some .imprisonment
  /-- [s8] 원문: "1998. 12. 22. 대법원에서 상고기각 판결을 선고받아 위 판결이 확정되자" -/
  f5 : w.finalOn = some 19981222

theorem holding (w : World) (hf : Findings w) : ¬ Withheld w := by
  obtain ⟨cs, hc, ht⟩ := hf.f2
  rintro ⟨_, _, _, cs', hc', c, hm, _, hs⟩
  rw [hc] at hc'; cases hc'
  obtain ⟨a, b, hab, ha⟩ := ht c hm
  simp only [InService, hab] at hs
  obtain ⟨_, ⟨e, he, hlt⟩, _⟩ := hs
  rw [hf.f1] at he; cases he
  exact absurd (Nat.lt_of_le_of_lt ha hlt) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.actual 19840511)
    crimes := some [⟨.dated 19850701 19971031, .intent, true⟩]
    penalty := some .imprisonment
    finalOn := some 19981222 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2000Du4514
