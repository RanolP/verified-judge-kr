import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1986-09-09 선고 85누556 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누556.md` (sha256 `d1bbaf56b896a0e2…`).
문장 대장: `docs/cit67/ledger/85누556.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C85Nu556

namespace I1

/-!
## 쟁점 85누556-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s13] 원문: "상여로 인정처분한 피고의 조처를 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: gross_amount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "판시 매출누락대금 전액을 원고법인의 대표이사인 소외 권태성에 대한 상여로 인정처분" -/
  f1 : w.booking = some .omittedSales
  /-- [s13] 원문: "판시 매출누락대금 전액을" -/
  f2 : w.amountBasis = some .gross

theorem holding (w : World) (hf : Findings w) : GrossAmountProper w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedSales
    amountBasis := some .gross }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C85Nu556
