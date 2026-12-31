import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2008-01-31 선고 2007도727 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2008-01-31_2007도727.md` (sha256 `a1873c22b6fa9e74…`).
문장 대장: `docs/badcheck2/ledger/2007도727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do727

namespace I1

/-!
## 쟁점 2007도727-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s10] 원문: "무죄로 판단한 것은 결론적으로 정당하다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: unauthorized_correction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s10] 원문: "그 수표들이 발행된 후에" -/
  f2 : w.act = some .delivered
  /-- [s10] 원문: "그 수표들이 발행된 후에 교체된 대표이사인 위 공소외인에 의해 피고인의 위임이나 동의 없이" -/
  f3 : w.role = some .corpSigner
  /-- [s10] 원문: "교체된 대표이사인 위 공소외인에 의해 피고인의 위임이나 동의 없이 그 발행일자가 정정되었고" -/
  f4 : w.correctedByOther = some true
  /-- [s10] 원문: "그 정정 전의 발행일자로부터 기산된 지급제시기간 내에 지급제시가 이루어지지 아니하였으므로" -/
  f5 : w.withinOriginal = some false

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_lateBeforeCorrection w hf.f1 ⟨hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    role := some .corpSigner
    correctedByOther := some true
    withinOriginal := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007도727-2 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "발행으로 보지 아니한 원심의 조치는 정당하고"

**미증명** (no_facts): 정정한 사람이 누구인지와 그 수표에 대한 결론을 말하는 구절이 없다. 법원은 정정이 발행이 아니라는 데까지만 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s11] 원문: "액면금액 및 발행일자 정정" -/
  f2 : w.act = some .corrected

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Issued w := by
  simp [Issued, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .corrected }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C2007Do727
