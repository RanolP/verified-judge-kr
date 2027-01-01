import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-10-13 선고 2009도8248 (근로기준법 위반(인정된죄명:근로자퇴직급여보장법 위반))

원문: precedent-kr `형사/대법원/대법원_2011-10-13_2009도8248.md` (sha256 `a86de01b35b705f8…`).
문장 대장: `docs/wage36/ledger/2009도8248.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2009Do8248

namespace I1

/-!
## 쟁점 2009도8248-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s81] 원문: "제9조 위반죄의 고의가 있었다고 단정하기는 어렵다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "근로자퇴직급여 보장법 제9조" -/
  f1 : w.charge = .rba
  /-- [s39] 원문: "공소외 6 유한회사의 대표자로서" -/
  f2 : w.role = some .corpRep
  /-- [s48] 원문: "2006. 5. 31.부터 2006. 9. 12. 사이에 퇴직하였는데" -/
  f3 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s79] 원문: "피고인이 이 사건 근로자들에 대한 각 퇴직금 지급의무의 존부에 관하여 다툴 만한 근거가 있다고 볼 수 있어" -/
  a1 : w.disputable
  /-- [s73] 원문: "이 사건 근로자들에게 퇴직금을 지급하였어야 함에도 이를 지급하지 아니한 것은 사실이나" -/
  a2 : w.owed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f3
  have _ := ha.a2
  exact exempt_of_noIntent w (Or.inl ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    role := some .corpRep
    endKind := some .retire
    disputable := True
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2009Do8248
