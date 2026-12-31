import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-06-28 선고 2007도1539 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2007-06-28_2007도1539.md` (sha256 `dc2b8218f633f953…`).
문장 대장: `docs/wage36/ledger/2007도1539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2007Do1539

namespace I1

/-!
## 쟁점 2007도1539-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s14] 원문: "피고인에게 구 근로기준법 제36조, 제112조 위반죄의 고의가 있었다고 단정하기는 어렵다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: dispute_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전문 개정되기 전의 것) 제36조, 제112조" -/
  f1 : w.charge = .lsa
  /-- [s13] 원문: "피고인은 공소외 1 주식회사의 대표자로서" -/
  f2 : w.role = some .corpRep
  /-- [s13] 원문: "이 사건 진정인들만이 불만을 가지고 공소외 1 주식회사를 퇴사하기에 이른 사실" -/
  f3 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고인으로서는 이 사건 각 상여금에 대한 지급의무의 존재에 관하여 다툴 만한 나름대로의 근거가 있었다고 할 것이고" -/
  a1 : w.disputable
  /-- [s10] 원문: "이 사건 각 상여금 및 퇴직금 차액의 지급의무를 인정한 것은 정당하고" -/
  a2 : w.owed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  exact exempt_of_noIntent w (Or.inl ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    endKind := some .retire
    disputable := True
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2007Do1539
