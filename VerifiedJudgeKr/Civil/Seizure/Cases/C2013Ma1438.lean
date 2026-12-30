import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2013-09-16 선고 2013마1438 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2013-09-16_2013마1438.md` (sha256 `81c4fd696673b758…`).
문장 대장: `docs/seiz246/ledger/2013마1438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Ma1438

namespace I1

/-!
## 쟁점 2013마1438-1 — 보정용

법원의 결론: 적법한 항고사유가 아니다
[s11] 원문: "이 사건 채권압류 및 추심명령에 대한 적법한 항고이유가 되지 아니한다고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: discharge_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 면책결정의 확정으로 채무자의 이 사건 집행채권에 관한 책임이 면제되었다고 하더라도, 이는" -/
  f1 : w.ground = some .dischargeFinal
  /-- [s10] 원문: "2013. 6. 26. 청구금액을 21,076,931원으로 하여 채무자가 제3채무자들에 대하여 가지는 예금채권에 관하여 채권압류 및 추심명령을 신청한 사실" -/
  f2 : w.filed = some 20130626
  /-- [s11] 원문: "위 면책결정 확정 후 비로소 신청되어 발령된 이 사건 채권압류 및 추심명령" -/
  f3 : w.afterDischarge = some true
  /-- [s11] 원문: "이 사건 채권압류 및 추심명령" -/
  f4 : w.order = some .collect

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f3⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .dischargeFinal
    filed := some 20130626
    afterDischarge := some true
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Ma1438
