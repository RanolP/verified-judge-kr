import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1988-03-08 선고 87다카2083 (공사금)

원문: precedent-kr `민사/대법원/대법원_1988-03-08_87다카2083.md` (sha256 `03353a451fb4873f…`).
문장 대장: `docs/sale573/ledger/87다카2083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C87DaKa2083

namespace I1

/-!
## 쟁점 87다카2083-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s21] 원문: "민법 제670조가 적용되지 않는다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: structure_special
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "판시 여관건물의 신축공사 도급계약을 체결함에 있어 수급인인 원고가" -/
  f1 : w.basis = some .work
  /-- [s12] 원문: "판시 여관건물의 신축공사" -/
  f2 : w.workKind = some .structure_

theorem holding (w : World) (hf : Findings w) : AtLeast w 60 := by
  exact atLeast60_of_structure w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87다카2083-2 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s18] 원문: "그 기간내에 발생한 하자에 대한 보수청구의 기간까지 1년내로 제한한 취지라고는 해석되지 아니하고"

이 판결이 스스로 세운 법리로 증명함: clause_occurrence
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "판시 여관건물의 신축공사 도급계약을 체결함에 있어 수급인인 원고가" -/
  f1 : w.basis = some .work
  /-- [s18] 원문: "이 사건 도급계약상의 하자보수에 관한 약정내용은 건물준공후 1년내에 발생한 하자에 대하여는 수급인이 그 보수책임을 진다는 것" -/
  f2 : w.clause = some (.occurrence 12)

theorem holding (w : World) (hf : Findings w) : ¬ ClauseLapsed w := by
  have _ := hf.f1
  exact not_clauseLapsed_of_clause w _ hf.f2 (fun _ h => by cases h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    clause := some (.occurrence 12) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.DefectPeriod.Cases.C87DaKa2083
