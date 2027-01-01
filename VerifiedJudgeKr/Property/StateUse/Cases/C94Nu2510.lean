import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1994-09-09 선고 94누2510 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-09-09_94누2510.md` (sha256 `ea27f820e91337e0…`).
문장 대장: `docs/stateprop72/ledger/94누2510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C94Nu2510

namespace I1

/-!
## 쟁점 94누2510-1 — 보정용

법원의 결론: 재산가액을 평가한 상태의 기준이 그르다
[s8] 원문: "원심판결에는 변상금 및 그 기준이 되는 사용료의 산정을 위한 국유재산가액의 평가에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: value_at_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "변상금 및 그 기준이 되는 사용료의 산정을 위한 국유재산가액의 평가" -/
  f1 : w.regime = .state
  /-- [s8] 원문: "이와 같이 무단점용부분이 형질변경에 의하여 임야에서 대지로 된 경우 피고가 그 현황을 대지로 보고 그 재산가액을 평가하여 이를 기초로 변상금을 산정한" -/
  f2 : w.valuedOn = some .altered
  /-- [s8] 원문: "피고가 1993.5.17.자로 원고에게 변상금 부과처분을 함에 있어서 위 무단점용부분의 현실이용상황을 대지로 보고 평가한 재산가액에 사용요율을 곱하는 방법으로 변상금을 산정한 사실" -/
  f3 : ∃ d, w.valuedDate = some d ∧ d ≤ 19930517
  /-- [s8] 원문: "원고가 1985년경 국유림인 속초시 (주소 1 생략) 국유림 554,396㎡중 460㎡를 임야에서 대지로 형질변경하여 주차장 및 창고로 무단점용하고 또 1989.9.경 위 국유림 중 457㎡를 임야에서 대지로 형질변경하여 정원으로 무단점용하고 있는 사실, 피고가 1993.5.17.자로 원고에게 변상금 부과처분을 함에 있어서" -/
  f4 : w.ownerChanged = some false

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ValuationWrong w := by
  intro hs
  obtain ⟨d, hd, hle⟩ := hf.f3
  have hlt : d < 20090731 := Nat.lt_of_le_of_lt hle (by decide)
  exact ⟨hs, .altered, .atStart, hf.f2, by simp [properCondition, hf.f1, hd, hf.f4, Nat.not_le.mpr hlt], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedOn := some .altered
    valuedDate := some 19930517
    ownerChanged := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu2510
