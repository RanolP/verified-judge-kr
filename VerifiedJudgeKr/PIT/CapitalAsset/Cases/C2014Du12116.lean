import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2015-01-15 선고 2014두12116 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2014두12116.md` (sha256 `eaaab8b7548634a2…`).
문장 대장: `docs/pit94/ledger/2014두12116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2014Du12116

namespace I1

/-!
## 쟁점 2014두12116-1 — 검증용(사후 검증)

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s15] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 원고들(주주 1인과 기타주주)의 주식 시가총액이 100억 원 이상이라는 문장과 발행법인이 주권상장법인이라는 인정사실 문장이 없다(법원은 시행령 조항의 효력과 가산세만 판단했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2010. 12. 27. 법률 제10408호로 개정되기 전의 것) 제94조 제1항 제3호 (가)목" -/
  f1 : w.lawBefore = some 10408
  /-- [s20] 원문: "이 사건 주식의 양도" -/
  f2 : w.asset = some .shares

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 시행령조항이 헌법상의 평등원칙, 조세법률주의 및 과잉금지원칙 등에 위배되어 무효라고 할 수 없다" -/
  a1 : w.decreeValid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10408
    asset := some .shares
    decreeValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2014Du12116
