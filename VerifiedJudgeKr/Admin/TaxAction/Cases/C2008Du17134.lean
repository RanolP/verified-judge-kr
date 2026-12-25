import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2009-05-14 선고 2008두17134 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2008두17134.md` (sha256 `f3eedef0e8ccfacc…`).
문장 대장: `docs/adm19/ledger/2008두17134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2008Du17134

namespace I2

/-!
## 쟁점 2008두17134-2 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s28] 원문: "증액경정처분에 흡수됨으로써 독립된 존재가치를 잃게 된 처분을 쟁송의 대상으로 삼은 것으로 부적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: absorb, absorb_after_22_2
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "원고의 이 사건 소 중 2005. 8. 1.자 2003 사업연도 법인세 부과처분의 취소를 구하는 부분" -/
  f1 : w.act = some (.determination .first)
  /-- [s28] 원문: "2007. 2. 1.자 증액경정처분" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .absorbed hf.f1 (.stated hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.TaxAction.Ledger.Cases.C2008Du17134
