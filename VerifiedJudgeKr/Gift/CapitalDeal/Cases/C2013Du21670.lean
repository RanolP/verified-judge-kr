import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2014-03-13 선고 2013두21670 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2013두21670.md` (sha256 `d4c5db410a31c34f…`).
문장 대장: `docs/gift38/ledger/2013두21670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du21670

namespace I1

/-!
## 쟁점 2013두21670-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s18] 원문: "실질과세의 원칙에 관한 법리오해 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "상증세법 제39조 제1항 제1호를 적용한 것" -/
  f1 : w.basis = some .capIncrease
  /-- [s13] 원문: "원고 등을 포함한 제3자에 대한 배정방식" -/
  f2 : w.thirdPartyAllot = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "신주를 시가보다 낮은 가액으로 배정받아" -/
  a1 : w.issuedBelowValue

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DirectLowAllot w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    thirdPartyAllot := true
    issuedBelowValue := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du21670
