import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2026-04-09 선고 2023두54761 (원천징수법인세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-09_2023두54761.md` (sha256 `7cd57a8f9f5c90e2…`).
문장 대장: `docs/cit93/ledger/2023두54761.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2023Du54761

namespace I1

/-!
## 쟁점 2023두54761-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)

**미증명** (court_undetermined): 제16조 양도소득 면제는 배척했으나 제6조 제7항의 무형의 개인재산 해당 여부와 매각 장소를 환송심이 심리하도록 해 처분의 적법 여부를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 노하우 등의 매각 대가로 수취한 확정적인 고정대가" -/
  f1 : w.asserted = .intangibleSale
  /-- [s13] 원문: "원고는 이 사건 소득이 「대한민국과 미합중국간의" -/
  f2 : w.claimed = some .us
  /-- [s9] 원문: "간암 표적치료용 화합물에 대한 기술 및 노하우" -/
  f4 : w.trademarkSold = false
  /-- [s55] 원문: "원고가 사업에 사용하는 재산" -/
  f5 : w.usedInBusiness = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "확정적인 고정대가일 뿐" -/
  a1 : w.contingentPrice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Relief .us w := by
  intro hr
  simp [Relief, CapitalAssetUS, hf.f1, hf.f4, hf.f5] at hr

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .intangibleSale
    claimed := some .us
    contingentPrice := some false
    trademarkSold := false
    usedInBusiness := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2023Du54761
