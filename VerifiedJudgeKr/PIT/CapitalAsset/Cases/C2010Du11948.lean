import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2012-04-26 선고 2010두11948 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-26_2010두11948.md` (sha256 `0c3149bf9b9390a6…`).
문장 대장: `docs/pit94/ledger/2010두11948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2010Du11948

namespace I3

/-!
## 쟁점 2010두11948-3 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s31] 원문: "이 사건 양도소득이 구 법인세법 제93조 제7호의 소득에 해당한다고 본 결론은 정당하고"

**미증명** (no_facts): 발행법인(노스게이트)의 주식이 상장·등록되지 않았다는 문장이 없고 부동산 등 자산비율의 수치도 없다. 원심(서울고법 2009누23886)의 '부동산이 자산 총액의 대부분'이라는 말은 처분이 적법하다는 결론 문장 안에 있다. s30·s31은 해당한다는 결론만 말한다(결론을 전제로 받으면 순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "영국의 유한 파트너십(limited partnership)인 원고들" -/
  f1 : w.transferorForeign = true
  /-- [s13] 원문: "2004. 9. 9. 이 사건 주식을 영국법인인" -/
  f2 : w.asset = some .shares
  /-- [s13] 원문: "2004. 9. 9. 이 사건 주식을 영국법인인" -/
  f3 : w.transferDate = some 20040909

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "모법인 구 법인세법 제93조 제7호의 위임범위를 벗어났다고 할 수 없다" -/
  a1 : w.decreeValid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferorForeign := true
    asset := some .shares
    transferDate := some 20040909
    decreeValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.CapitalAsset.Cases.C2010Du11948
