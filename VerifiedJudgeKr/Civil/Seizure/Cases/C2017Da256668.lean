import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2022-08-11 선고 2017다256668 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2022-08-11_2017다256668.md` (sha256 `86a878d97aec3ca9…`).
문장 대장: `docs/seiz246/ledger/2017다256668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2017Da256668

namespace I1

/-!
## 쟁점 2017다256668-1 — 검증용(사후 검증)

법원의 결론: 물상대위권자는 배당기일까지의 부대채권을 포함해 우선배당받을 수 있다
[s32] 원문: "원래 우선변제권을 행사할 수 있는 범위 내에서 원고가 구하는 바에 따라 우선배당을 받을 수 있다"

이 판결이 스스로 세운 법리로 증명함: accessory_priority
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고는 2014. 11. 18. 이 사건 제2순위 근저당권에 기한 물상대위권을 행사하여" -/
  f1 : w.filed = some 20141118
  /-- [s21] 원문: "2014. 12. 4. 그 압류 및 추심명령을 받았다" -/
  f2 : w.ordered = some 20141204
  /-- [s21] 원문: "그 압류 및 추심명령을 받았다" -/
  f3 : w.order = some .collect
  /-- [s21] 원문: "이 사건 제2순위 근저당권에 기한 물상대위권을 행사하여" -/
  f4 : w.subrogation = some true
  /-- [s23] 원문: "청구채권 중 부대채권의 범위를 각각 해당 신청일 무렵까지의 확정금액으로 기재하였다" -/
  f5 : w.accessoryFixed = some true
  /-- [s24] 원문: "이에 따라 배당절차가 개시되었다" -/
  f6 : w.distributionOpened = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고가 신청일까지의 부대채권액만 배당받겠다는 의사를 명확하게 표시하였다는 등의 특별한 사정이 있다고 보기 어렵다" -/
  a1 : ¬ w.accessoryWaived

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FullAccessoryPriority w := by
  exact ⟨hf.f4, hf.f5, hf.f6, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20141118
    ordered := some 20141204
    order := some .collect
    subrogation := some true
    accessoryFixed := some true
    distributionOpened := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2017Da256668
