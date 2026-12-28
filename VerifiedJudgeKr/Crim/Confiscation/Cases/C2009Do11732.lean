import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2010-05-13 선고 2009도11732 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2010-05-13_2009도11732.md` (sha256 `4663dfc835bef9ae…`).
문장 대장: `docs/confisc48/ledger/2009도11732.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2009Do11732

namespace I1

/-!
## 쟁점 2009도11732-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s29] 원문: "이를 피고인으로부터 몰수 또는 추징할 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: adjunct_uncharged
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "변호사법 제116조를 적용하여" -/
  f1 : w.basis = .attorney116
  /-- [s28] 원문: "피고인이 위 소송대리의 대가로 금품 등을 받은 사실은 적시되어 있지 않다" -/
  f2 : w.crimeFact = some .uncharged

theorem holding (w : World) (hf : Findings w) : ¬ Confiscable w ∧ ¬ Collectible w := by
  have h : ¬ NexusOk w := by simp [NexusOk, hf.f2]
  exact ⟨not_confiscable_of_nexus w h, not_collectible_of_nexus w h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    crimeFact := some .uncharged }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2009Do11732
