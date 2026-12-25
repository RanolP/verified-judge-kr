import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2026-04-02 선고 2022두33507 (법인(원천)세경정거부처분취소청구의소[국내 미등록 상표권의 양도대가가 국내원천소득에 해당하는지 문제 된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-04-02_2022두33507.md` (sha256 `d0667206c80d255c…`).
문장 대장: `docs/cit93/ledger/2022두33507.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2022Du33507

namespace I1

/-!
## 쟁점 2022두33507-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s44] 원문: "우리나라에 과세권이 없다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: capital_asset_us, contingent_royalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "미국법인에 위 금원(이하 ‘이 사건 소득’이라 한다)을 지급하면서 같은 해 10. 10. 피고에게 이에 대한 원천징수분 법인세를 납부하였다" -/
  f1 : w.taxedAs = .recipient
  /-- [s10] 원문: "미국 법률에 따라 설립된" -/
  f2 : w.usCorporation = true
  /-- [s10] 원문: "미국 법률에 따라 설립된" -/
  f3 : w.recipientState = some .us
  /-- [s11] 원문: "한미조세협약" -/
  f4 : w.claimed = some .us
  /-- [s10] 원문: "상표(이하 ‘이 사건 상표’라 한다)를 미화 210만 달러에 양수" -/
  f5 : w.trademarkSold = true
  /-- [s26] 원문: "미국법인이 이 사건 상표를 매각함으로써 얻은 소득" -/
  f7 : w.asserted = .intangibleSale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "‘조건부 변동대가’에 해당한다고 볼 수 없음" -/
  a1 : w.contingentPrice = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable .factualUse w := by
  refine not_taxable_of_shield ⟨.us, hf.f4, ⟨Or.inl ⟨Or.inr hf.f1, hf.f3, ?_⟩, Or.inr ⟨rfl, hf.f2⟩⟩, ?_⟩
  · intro h
    simp [PassiveIncome, hf.f7] at h
  · simp [Relief, TreatyExcluded, CapitalAssetUS, hf.f7, ha.a1, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxedAs := .recipient
    usCorporation := true
    recipientState := some .us
    claimed := some .us
    trademarkSold := true
    contingentPrice := some false
    asserted := .intangibleSale }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2022Du33507
