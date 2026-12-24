import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2013-10-31 선고 2010두4599 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-31_2010두4599.md` (sha256 `7bab5784c2cd59d8…`).
문장 대장: `docs/nts22/ledger/2010두4599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2010Du4599

namespace I2

/-!
## 쟁점 2010두4599-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s37] 원문: "2002. 3. 25.자 부과처분을 이유로 위 253,890,994원의 세액 부분을 징수할 수 없다는 취지의 원고의 예비적 주장은 받아들일 수 없음이 분명하다"

이 판결이 스스로 세운 법리로 증명함: absorption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "피고가 2001. 8. 1." -/
  f1 : w.increaseOn = some 20010801
  /-- [s32] 원문: "피고가 2002. 3. 25." -/
  f2 : w.laterIncreaseOn = some 20020325

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "위 253,890,994원 부분이 2000 사업연도 법인세 등의 정당한 세액 범위를 넘는 부분에 해당하지 아니하는" -/
  a1 : w.withinProperTax

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EarlierIncreaseStillCollectable w := by
  exact ⟨⟨20010801, 20020325, hf.f1, hf.f2, by decide⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    increaseOn := some 20010801
    laterIncreaseOn := some 20020325
    withinProperTax := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2010Du4599
