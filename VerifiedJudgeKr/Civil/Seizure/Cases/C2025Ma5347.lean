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

법원의 결론: 압류·전부명령은 실체상 효력이 없다
[s22] 원문: "이 사건 채권압류 및 전부명령은 변제계획인가결정으로 효력을 상실하였다"

**미증명** (rule_gap): 법원은 변제계획인가결정으로 압류·전부명령이 효력을 잃었다고 했다(채무자회생법 제615조 제3항). 규칙 Ineffective에는 변제계획 인가에 따른 실효가 없다. 확정되지 않았다는 갈래로 Ineffective w가 서기는 하지만, 법원이 든 이유가 아니고 압류명령까지 실효되었다는 결론을 뒷받침하지 못하므로 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NewProcedure w ∧ w.final = some false := by
  exact ⟨Or.inr hf.f1, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    execAct := some true
    ordered := some 20240607
    kind := some .wage
    final := some false
    ground := some .rehabOpened }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2025Ma5347
