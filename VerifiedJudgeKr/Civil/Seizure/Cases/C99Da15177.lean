import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2001-09-25 선고 99다15177 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2001-09-25_99다15177.md` (sha256 `4a8c2cae67336efb…`).
문장 대장: `docs/seiz246/ledger/99다15177.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Da15177

namespace I1

/-!
## 쟁점 99다15177-1 — 보정용

법원의 결론: 존재하지 않는 채권(부분)에서는 집행채권이 소멸하지 않는다
[s9] 원문: "원심의 판단은 위 법리를 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: later_absent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 압류 및 전부명령을 받고 그 명령이 확정되었으나" -/
  f1 : w.final = some true
  /-- [s8] 원문: "위 피압류채권 중 그 금액을 초과하는 부분은 부존재하는 것으로 확정된 사실" -/
  f2 : w.laterAbsent = some true
  /-- [s8] 원문: "이 사건 압류 및 전부명령을 받고" -/
  f3 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : Undischarged w := by
  exact Or.inr hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    final := some true
    laterAbsent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C99Da15177
