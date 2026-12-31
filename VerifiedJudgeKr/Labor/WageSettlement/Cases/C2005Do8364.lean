import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2006-05-11 선고 2005도8364 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-05-11_2005도8364.md` (sha256 `73e11e1530c0d9f5…`).
문장 대장: `docs/wage36/ledger/2005도8364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do8364

namespace I2

/-!
## 쟁점 2005도8364-2 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s30] 원문: "이 사건 공소는 그로부터 3년이 지나 제기되어 공소시효가 완성된 때에 해당하므로, 형사소송법 제326조 제3호에 의하여 면소를 선고한다"

이 판결이 스스로 세운 법리로 증명함: accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s22] 원문: "공소외 1이 피고인의 사업장에서 퇴직한" -/
  f2 : w.endKind = some .retire
  /-- [s22] 원문: "이 사건 공소는 그로부터 3년이 지난 2003. 11. 26. 제기되었으므로" -/
  f4 : w.indictedOn = some 20031126
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.limitationTolled = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "공소외 1이 피고인의 사업장에서 퇴직한 2000. 3. 4.경" -/
  a1 : w.endDate = some 20000304

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AgreedInTime w → TimeBarred w := by
  intro hx
  refine ⟨?_, hx, 20000304, 20031126, 3, ha.a1, hf.f4, by decide, hf.f5, by decide⟩
  rintro ⟨r, hr, h⟩
  rw [ha.a1] at hr
  cases hr
  exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20000304
    indictedOn := some 20031126 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2005Do8364
