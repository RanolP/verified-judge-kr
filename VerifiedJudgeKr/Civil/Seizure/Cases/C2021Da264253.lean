import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2023-03-30 선고 2021다264253 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2023-03-30_2021다264253.md` (sha256 `5d94f73ef300614e…`).
문장 대장: `docs/seiz246/ledger/2021다264253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2021Da264253

namespace I1

/-!
## 쟁점 2021다264253-1 — 검증용(사후 검증)

법원의 결론: 전부명령의 효력이 집행채무자가 아닌 다른 불가분채권자에게 미치지 않는다
[s42] 원문: "원고들에게는 이 사건 압류 및 전부명령의 효력이 미치지 않으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "임대차보증금반환채권 중 43,404,524원에 관하여 압류 및 전부명령" -/
  f1 : w.seized = some 43404524
  /-- [s18] 원문: "받아 그대로 확정되었다" -/
  f2 : w.final = some true
  /-- [s18] 원문: "압류 및 전부명령" -/
  f3 : w.order = some .transfer
  /-- [s18] 원문: "소외 1의 채권자 소외 2는 2017. 12. 1. 대전지방법원 2017타채14602호로 소외 1의 피고에 대한 임대차보증금반환채권 중" -/
  f4 : w.oneOfCreditors = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 임대차계약에 따른 임대차보증금반환채권(이하 ‘이 사건 임대차보증금반환채권’이라 한다)은 공동임차인인 원고들과 소외 1의 불가분채권이라고 판단하였다" -/
  a1 : w.indivisible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoEffectOnCoCreditor w := by
  exact ⟨hf.f3, hf.f4, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    seized := some 43404524
    final := some true
    order := some .transfer
    oneOfCreditors := some true
    indivisible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2021Da264253
