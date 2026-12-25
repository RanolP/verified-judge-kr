import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 1999-09-21 선고 97누17674 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-09-21_97누17674.md` (sha256 `a7e3e0063db157e2…`).
문장 대장: `docs/pit94/ledger/97누17674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C97Nu17674

namespace I1

/-!
## 쟁점 97누17674-1 — hold-out(사후 검증)

법원의 결론: 그 과세는 위법하다
[s10] 원문: "의정부 임야 및 인천 대지의 양도 역시 부동산매매업에 해당하여 그로 인한 소득은 종합소득세의 부과대상이 된다"

**미증명** (other): `Taxable`이 `¬ BusinessExcluded`를 요구하므로 `¬ Taxable`은 a1(`realEstateBusiness`)에서 바로 나온다. 그러나 a1은 다툼이 된 요건이고 그 구절(s10)이 곧 결론이라 증명으로 세지 않는다(순환). 수익 목적·계속성·반복성을 원자 사실(s10의 분양 이력, 취득·양도)에서 끌어내는 규칙은 없다("사회통념" 판단).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제20조 제1항 제8호(현행 제19조 제1항 제12호 참조), 제23조 제1항 제1호" -/
  f1 : w.lawBefore = some 4803
  /-- [s8] 원문: "1988. 12. 24. 이를 모두 양도한" -/
  f2 : w.transferDate = some 19881224
  /-- [s8] 원문: "인천 남구 (주소 3, 4, 5 생략) 대지 3필지를 각 취득하였다가" -/
  f3 : w.asset = some .land

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "의정부 임야 및 인천 대지의 양도 역시 부동산매매업에 해당하여" -/
  a1 : w.realEstateBusiness

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    transferDate := some 19881224
    asset := some .land
    realEstateBusiness := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C97Nu17674
