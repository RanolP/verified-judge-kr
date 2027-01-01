import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-09-23 선고 2003두6870 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2003두6870.md` (sha256 `086d1bad27f41c97…`).
문장 대장: `docs/cit40/ledger/2003두6870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du6870

namespace I2

/-!
## 쟁점 2003두6870-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s13] 원문: "1998 사업년도의 손금에 산입할 것이 아니라"

이 판결이 스스로 세운 법리로 증명함: gaapPriorError, priorError
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 이를 손금불산입한 것" -/
  f1 : w.disp = false
  /-- [s8] 원문: "허위의 자산을 계상한 다음 1980.부터 1990.까지 이에 대한 인정이자를 가산하여 온 것" -/
  f2 : ∃ e, w.errorName = some e ∧ 1980 ≤ e ∧ e ≤ 1990
  /-- [s8] 원문: "1998 사업연도에 그 채권 상당액을 장부상 소멸시키고 대손금으로 처리한 것" -/
  f3 : w.yName = some 1998

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  obtain ⟨e, he, _, h2⟩ := hf.f2
  exact Or.inr ⟨hf.f1, Or.inr (.priorError e 1998 he hf.f3 (Nat.lt_of_le_of_lt h2 (by decide)) (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    errorName := some 1980
    yName := some 1998 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2003Du6870
