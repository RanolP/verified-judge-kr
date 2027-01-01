import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2017-08-18 선고 2017도6229 (강제집행면탈)

원문: precedent-kr `형사/대법원/대법원_2017-08-18_2017도6229.md` (sha256 `ca4b9c848a783333…`).
문장 대장: `docs/seiz246/ledger/2017도6229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2017Do6229

namespace I1

/-!
## 쟁점 2017도6229-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s10] 원문: "휴업급여를 수령한 행위는 죄가 되지 않는다고 판단하여"

이 판결이 스스로 세운 법리로 증명함: evasion_receiving
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "산업재해보상보험법 제52조의 휴업급여를 받을 권리" -/
  f1 : w.kind = some .workersComp
  /-- [s10] 원문: "장차 지급될 휴업급여 수령계좌를" -/
  f2 : w.paidOut = some false
  /-- [s10] 원문: "휴업급여 수령계좌를 기존의 압류된 예금계좌에서 압류가 되지 않은 다른 예금계좌로 변경하여 휴업급여를 수령한 행위" -/
  f3 : w.actOnClaim = some true

theorem holding (w : World) (hf : Findings w) : NoEvasionCrime w := by
  exact ⟨⟨ExemptScope.workersComp hf.f1, hf.f2⟩, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .workersComp
    paidOut := some false
    actOnClaim := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2017Do6229
