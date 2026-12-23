import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1989-02-14 선고 88누3185 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누3185.md` (sha256 `5b94093e3973d39e…`).
문장 대장: `docs/inh13/ledger/88누3185.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C88Nu3185

namespace I2

/-!
## 쟁점 88누3185-2 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s17] 원문: "이 대지를 상속재산에 포함시킬 수는 없을 것이고 중도금을 사망하기 1년 이내에 수령하였다고 해서 이 중도금 상당을 위 법조에 의하여 상속재산에 포함시켜야 한다는 법리도 아니므로"

이 판결이 스스로 세운 법리로 증명함: disposal_date, old_law_quoted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s17] 원문: "소외 망 김진규는 1983.3.15. 사망하였는데" -/
  f2 : w.death = some 19830315
  /-- [s17] 원문: "대지 483평을 매각하였다는 것이므로" -/
  f3 : w.source = .disposal
  /-- [s17] 원문: "그로부터 1년 이전인 1982.2.20. 그 소유의 울산시 우정동 286의 7 대지 483평을 매각하였다는 것이므로" -/
  f4 : w.actTiming = .on 19820220

theorem holding (w : World) (hf : Findings w) : ¬ Presumed w := by
  apply not_presumed_of_not_threshold
  intro h
  simp [ThresholdMet, Old0, Old1, Act97, Act2000, verIn, ActWithin, Within, hf.f1, hf.f2, hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    death := some 19830315
    source := .disposal
    actTiming := .on 19820220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C88Nu3185
