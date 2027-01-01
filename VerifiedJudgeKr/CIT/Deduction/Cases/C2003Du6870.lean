import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2004-09-23 선고 2003두6870 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2003두6870.md` (sha256 `086d1bad27f41c97…`).
문장 대장: `docs/cit19/ledger/2003두6870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2003Du6870

namespace I1

/-!
## 쟁점 2003두6870-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s9] 원문: "관계 법령 및 기록에 비추어 보면, 원심의 위와 같은 인정과 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 법인세법상 대손금에 관한 법리오해나 채증법칙위배 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: fictitious_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1998 사업연도에 그 채권 상당액을 장부상 소멸시키고 대손금으로 처리한" -/
  f1 : w.writeOff = true
  /-- [s8] 원문: "채권이 있는 것처럼 허위의 자산을 계상한" -/
  f2 : w.claimExisted = some false
  /-- [s8] 원문: "1980.부터 1990.까지 이에 대한 인정이자를 가산하여 온 것" -/
  f3 : w.lastEntryYear = some 1990
  /-- [s8] 원문: "1998 사업연도에 그 채권 상당액을 장부상 소멸시키고 대손금으로 처리한" -/
  f4 : w.claimYear = some 1998

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .noClaim 1990 1998 hf.f1 hf.f2 hf.f3 hf.f4 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writeOff := true
    claimExisted := some false
    lastEntryYear := some 1990
    claimYear := some 1998 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2003Du6870
