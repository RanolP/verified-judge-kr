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

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s42] 원문: "원고들에게는 이 사건 압류 및 전부명령의 효력이 미치지 않으므로"

**미증명** (rule_gap): 다툰 것은 불가분채권자 한 사람을 집행채무자로 한 전부명령의 효력이 다른 불가분채권자에게 미치는지다. 규칙은 한 채권자의 전부명령과 한 피압류채권만 보고, 집행채무자가 아닌 사람에 대한 효력 범위를 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "임대차보증금반환채권 중 43,404,524원에 관하여 압류 및 전부명령" -/
  f1 : w.seized = some 43404524
  /-- [s18] 원문: "받아 그대로 확정되었다" -/
  f2 : w.final = some true
  /-- [s18] 원문: "압류 및 전부명령" -/
  f3 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ Settled w := by
  exact ⟨hf.f3, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    seized := some 43404524
    final := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2021Da264253
