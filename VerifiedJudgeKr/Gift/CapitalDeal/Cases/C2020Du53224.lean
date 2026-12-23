import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2024-04-12 선고 2020두53224 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2020두53224.md` (sha256 `920aed2c233f7741…`).
문장 대장: `docs/gift38/ledger/2020두53224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du53224

namespace I1

/-!
## 쟁점 2020두53224-1 — 검증용(사후 검증)

법원의 결론: 과세요건을 갖추지 못했거나 제외 규정에 해당한다(처분 위법)
[s30] 원문: "구 상증세법 제4조 제1항 제6호를 근거로 증여세를 과세할 수 없다"

이 판결이 스스로 세운 법리로 증명함: limits
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2016. 12. 20. 법률 제14388호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 14388
  /-- [s14] 원문: "제4조 제1항 제6호, 제4호 및 제40조 제1항 제2호 (다)목에 따라 2018. 2. 8. 원고에게 각 증여세(가산세 포함)를 결정·고지하였다" -/
  f2 : w.basis = .general
  /-- [s13] 원문: "신주인수권을 행사하여 ○○○의 주식으로 전환하였는데" -/
  f3 : w.deal = .cbConvert
  /-- [s14] 원문: "제40조 제1항 제2호 (다)목" -/
  f4 : w.cbClause = .relatedNonHolder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "발행 법인 최대주주의 특수관계인이 아닌 자가 전환사채를 인수한" -/
  a1 : ¬ Related w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  apply not_taxable_of_limits w hf.f2
  simp only [WithinLimits, Limits, hf.f3]
  intro ⟨_, _, hr⟩
  simp only [Req, ConvReq, hf.f4] at hr
  exact ha.a1 hr.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14388
    deal := .cbConvert
    cbClause := .relatedNonHolder }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [Related, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2020Du53224
