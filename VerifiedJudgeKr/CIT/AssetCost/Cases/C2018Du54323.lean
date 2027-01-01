import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2022-06-30 선고 2018두54323 (법인세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-06-30_2018두54323.md` (sha256 `31cddd29b684361d…`).
문장 대장: `docs/cit41/ledger/2018두54323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2018Du54323

namespace I2

/-!
## 쟁점 2018두54323-2 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s31] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "흡수합병하였다" -/
  f1 : w.method = .mergedAsset
  /-- [s10] 원문: "2012. 11. 30." -/
  f2 : w.era = some (eraOfDate 20121130)
  /-- [s29] 원문: "원고도 이 사건 주식을 쿠쿠홈시스의 기존 장부가액으로 승계하였으므로" -/
  f4 : w.officeBasis = some .predecessorBook

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "적격합병으로 보고 그로 인한 양도손익이 없는 것으로 법인세를 신고하고" -/
  a1 : w.qualified = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeRight w := by
  refine ⟨fun h => by simp [hf.f1] at h, _, hf.f4, ?_⟩ ; simp [basis, eraOfDate, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .mergedAsset
    era := some (eraOfDate 20121130)
    qualified := true
    officeBasis := some .predecessorBook }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2018Du54323
