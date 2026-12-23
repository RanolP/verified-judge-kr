import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2015-05-14 선고 2015두36034 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-05-14_2015두36034.md` (sha256 `30f66d57921c8a99…`).
문장 대장: `docs/pit104/ledger/2015두36034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2015Du36034

namespace I1

/-!
## 쟁점 2015두36034-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s12] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): (1) 판결문에 양도일이 없다. 규칙의 Before(2016년 개정 전)는 양도일이 있으면 양도일로 따지므로 양도일을 모르는 채로는 증명되지 않는다(선고일은 쓰지 않는다). (2) 주식 발행법인이 중소기업에 해당한다고 직접 말하는 구절이 없다. 판결문은 '중소기업의 주식'인지 판단할 때 공정거래법 제14조의3(소급 편입 간주)을 적용할 수 없다는 해석과 그와 달리 한 처분이 위법하다는 결론만 적고, 중소기업 해당 여부에 관한 원심 인정사실은 '판시와 같은 사실'로 생략하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 이 사건 주식양도에 대하여 100분의 20의 양도소득세율과 최대주주 할증평가규정을 적용하여 양도소득세를 부과한 이 사건 처분" -/
  f1 : w.applied = .shareGeneral
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제104조 제1항 제4호" -/
  f2 : w.lawBefore = some 9897

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .shareGeneral
    lawBefore := some 9897 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2015Du36034
