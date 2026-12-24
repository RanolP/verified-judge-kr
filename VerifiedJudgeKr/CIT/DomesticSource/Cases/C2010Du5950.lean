import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2012-01-27 선고 2010두5950 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-01-27_2010두5950.md` (sha256 `d8982ec79901e57f…`).
문장 대장: `docs/cit93/ledger/2010두5950.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2010Du5950

namespace I1

/-!
## 쟁점 2010두5950-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s16] 원문: "이러한 원심의 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: entity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고에 대하여는 약 613억 원의 양도소득세를 과세하는 이 사건 처분" -/
  f1 : w.taxedAs = .oneResident
  /-- [s15] 원문: "원고는 개인이 아닌 영리단체로서 그 구성원들에게 약정에 따라 이익을 분배하므로" -/
  f2 : w.distributes = true

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  refine not_taxable_of_taxpayer ?_
  simp [ProperTaxpayer, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxedAs := .oneResident
    distributes := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2010Du5950
