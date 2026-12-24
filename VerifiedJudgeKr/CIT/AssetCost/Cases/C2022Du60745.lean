import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2024-07-25 선고 2022두60745 (법인세경정거부처분취소[법인세법상 자산의 취득가액에 관한 조세심판원 재조사 결정의 기속력이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-07-25_2022두60745.md` (sha256 `cb7b2ee080be7bbc…`).
문장 대장: `docs/cit41/ledger/2022두60745.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2022Du60745

namespace I2

/-!
## 쟁점 2022두60745-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s40] 원문: "필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 취득가액(금액)을 정하지 않고 파기환송했다. 재조사 결정의 기속력 판단은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "조합원들이 현물출자한 토지 및 건물" -/
  f1 : w.method = .contributedAsset

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "취득 당시 시가가 불분명하고, 객관적·합리적인 방법으로 평가된 감정가액도 별도로 존재하지 않음" -/
  a1 : w.noReliableMarketValue

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SupplementaryAllowed w := by
  exact ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .contributedAsset
    noReliableMarketValue := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2022Du60745
