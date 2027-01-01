import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2009-01-28 선고 2008마1440 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2009-01-28_2008마1440.md` (sha256 `ca4ac79f55b2b82b…`).
문장 대장: `docs/seiz246/ledger/2008마1440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma1440

namespace I1

/-!
## 쟁점 2008마1440-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s8] 원문: "정당의 국가에 대한 정당보조금지급채권은 그 양도가 금지된 것으로서 강제집행의 대상이 될 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: subsidy_nature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "압류대상 채권은 정치자금법에 의한 채무자의 제3채무자에 대한 정당보조금지급채권" -/
  f1 : w.kind = some .subsidy
  /-- [s8] 원문: "정치자금법에서 열거하고 있는 용도 외에 정당보조금을 사용할 수 없고" -/
  f2 : w.useRestricted = some true
  /-- [s8] 원문: "정당을 보호·육성하고 재정상 원조를 하기 위한 목적에서 지급하는 것" -/
  f3 : w.publicAid = some true
  /-- [s8] 원문: "이를 위반한 경우 형사처벌의 대상이 된다" -/
  f4 : w.misuseSanction = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  exact ExemptScope.subsidy hf.f1 hf.f3 hf.f2 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .subsidy
    useRestricted := some true
    publicAid := some true
    misuseSanction := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma1440
