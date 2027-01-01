import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2025-05-09 선고 2025마5347 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2025-05-09_2025마5347.md` (sha256 `f04409cbb0111ec9…`).
문장 대장: `docs/seiz246/ledger/2025마5347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2025Ma5347

namespace I1

/-!
## 쟁점 2025마5347-1 — 검증용(사후 검증)

법원의 결론: 전부명령을 취소하고 신청을 기각해야 한다
[s25] 원문: "제1심결정을 취소하고 채권자의 이 사건 채권압류 및 전부명령 신청을 기각하며"

이 판결이 스스로 세운 법리로 증명함: rehab_refiled, rehab_suspend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "민사집행법 제49조 제2호, 제229조 제7항, 제8항" -/
  f1 : w.execAct = some true
  /-- [s16] 원문: "제1심 사법보좌관은 2024. 6. 7. 인천지방법원 2022개회1030256 개인회생 사건의 집행력 있는 개인회생채권자표 정본에 기재된 채권자의 채무자에 대한 채권(이하 ‘이 사건 집행채권’이라 한다)에 기하여 채무자의 제3채무자에 대한 급여 채권(이하 ‘이 사건 피전부채권’이라 한다)을 대상으로 한 이 사건 채권압류 및 전부명령을 하였다" -/
  f2 : w.ordered = some 20240607
  /-- [s16] 원문: "채무자의 제3채무자에 대한 급여 채권" -/
  f3 : w.kind = some .wage
  /-- [s18] 원문: "같은 날 이 사건 채권압류 및 전부명령에 대한 즉시항고를 제기하면서" -/
  f4 : w.final = some false
  /-- [s20] 원문: "2024. 7. 26. 개인회생절차개시결정을 하고" -/
  f5 : w.ground = some .rehabOpened
  /-- [s16] 원문: "이 사건 채권압류 및 전부명령을 하였다" -/
  f6 : w.order = some .transfer
  /-- [s21] 원문: "채권자목록에 이 사건 집행채권이 포함되어 있고" -/
  f7 : w.rehabListed = some true
  /-- [s20] 원문: "2025. 1. 21. 변제계획인가결정을 하였다" -/
  f8 : w.planApproved = some true
  /-- [s21] 원문: "이 사건 피전부채권이 개인회생재단에 속한 재산으로 되어 있으며" -/
  f9 : w.inEstate = some true
  /-- [s21] 원문: "이 사건 채권압류 및 전부명령에 관하여 다르게 정하고 있는 내용은 없다" -/
  f10 : w.planOtherwise = some false

theorem holding (w : World) (hf : Findings w) : MustCancel w := by
  exact ⟨hf.f6, hf.f4, hf.f5, hf.f7, hf.f9, hf.f8, by simp [hf.f10]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    execAct := some true
    ordered := some 20240607
    kind := some .wage
    final := some false
    ground := some .rehabOpened
    order := some .transfer
    rehabListed := some true
    planApproved := some true
    inEstate := some true
    planOtherwise := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2025Ma5347
