import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2009-11-12 선고 2009도7908 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2009-11-12_2009도7908.md` (sha256 `29b13ee256da0406…`).
문장 대장: `docs/wage36/ledger/2009도7908.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2009Do7908

namespace I1

/-!
## 쟁점 2009도7908-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s11] 원문: "위 근로기준법위반의 죄 역시 그 구성요건사실에 대한 증명이 없게 되었다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: dismissal_revoked, lawful_termination
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법(2007. 4. 11. 법률 제8372호로 전부 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s11] 원문: "위 공소외인에 대한 2006. 12. 27. 자 해고처분" -/
  f2 : w.endKind = some .dismissal
  /-- [s11] 원문: "경남지방노동위원회의 원직복귀명령에 따라 이를 취소하고 복직 발령을 함으로써" -/
  f3 : w.dismissalRevoked = true

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  have _ := hf.f1
  exact not_offense_of_not_terminated w (not_terminated_of_revoked w hf.f2 hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .dismissal
    dismissalRevoked := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2009Do7908
