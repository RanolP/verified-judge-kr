import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1990-08-14 선고 90도1317 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1990-08-14_90도1317.md` (sha256 `430904440e14d8ac…`).
문장 대장: `docs/badcheck2/ledger/90도1317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C90Do1317

namespace I1

/-!
## 쟁점 90도1317-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "부정수표단속법 제2조 제2항 위반의 범죄를 구성하지 않는다"

이 판결이 스스로 세운 법리로 증명함: legal_restraint
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s10] 원문: "회사정리법상의 보전처분이 있은 후에 지급제시가 되었다면" -/
  f2 : w.restrainedAtPresent = some true

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_restraint w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    restrainedAtPresent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C90Do1317
