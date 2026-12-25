import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# pit94 미증명 쟁점의 반대 결론 시험 (2026-12-25, 에이전트 작성)

`lake env lean docs/pit94/unproved_opposite_test.lean`이 종료 코드 0이면 아래가 모두 성립한다.
`not_forced`는 옮긴 전제를 만족하면서 목표가 거짓인 `World`가 있다는 것, `forced`는 전제만으로 목표가 선다는 것이다.
`rules.json`의 goals 전부를 다룬다. `court_undetermined` 쟁점은 뺐다.
-/
set_option linter.unusedVariables false
open VJK.PIT.CapitalAsset

/-! ## 2006두10177-1 (법원: lawful) -/
theorem «2006두10177-1_court_lawful_not_forced» : ∃ w : World, (w.lawBefore = some 6292) ∧ (w.asset = some .shares) ∧ (w.listing = some .kosdaq) ∧ (w.decreeValid) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ lawBefore := some 6292, asset := some .shares, listing := some .kosdaq, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2006두10177-1_opposite_unlawful_not_forced» : ∃ w : World, (w.lawBefore = some 6292) ∧ (w.asset = some .shares) ∧ (w.listing = some .kosdaq) ∧ (w.decreeValid) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ offMarket := some true, lawBefore := some 6292, asset := some .shares, listing := some .kosdaq, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2006두18041-1 (법원: lawful) -/
theorem «2006두18041-1_court_lawful_not_forced» : ∃ w : World, (w.lawBefore = some 6292) ∧ (w.decreeValid) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ lawBefore := some 6292, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2006두18041-1_opposite_unlawful_not_forced» : ∃ w : World, (w.lawBefore = some 6292) ∧ (w.decreeValid) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ asset := some .land, lawBefore := some 6292, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2010두11948-3 (법원: lawful) -/
theorem «2010두11948-3_court_lawful_not_forced» : ∃ w : World, (w.transferorForeign = true) ∧ (w.asset = some .shares) ∧ (w.transferDate = some 20040909) ∧ (w.decreeValid) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ transferorForeign := true, asset := some .shares, transferDate := some 20040909, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2010두11948-3_opposite_unlawful_not_forced» : ∃ w : World, (w.transferorForeign = true) ∧ (w.asset = some .shares) ∧ (w.transferDate = some 20040909) ∧ (w.decreeValid) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ listing := some .unlisted, transferorForeign := true, asset := some .shares, transferDate := some 20040909, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2011두18557-1 (법원: unlawful) -/
theorem «2011두18557-1_opposite_lawful_not_forced» : ∃ w : World, (w.issuerDomestic = some true) ∧ (w.listing = some .unlisted) ∧ (w.lawBefore = some 8144) ∧ (w.asset = some .shares) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ issuerDomestic := some true, listing := some .unlisted, asset := some .shares, lawBefore := some 8144, realEstateBusiness := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2011두18557-1_court_unlawful_not_forced» : ∃ w : World, (w.issuerDomestic = some true) ∧ (w.listing = some .unlisted) ∧ (w.lawBefore = some 8144) ∧ (w.asset = some .shares) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ issuerDomestic := some true, listing := some .unlisted, asset := some .shares, lawBefore := some 8144 }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2012두7400-1 (법원: lawful) -/
theorem «2012두7400-1_court_lawful_not_forced» : ∃ w : World, (w.transferredBefore = some 20050805) ∧ (w.asset = some .shares) ∧ (w.lawBefore = some 7837) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ transferredBefore := some 20050805, asset := some .shares, lawBefore := some 7837 }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2012두7400-1_opposite_unlawful_not_forced» : ∃ w : World, (w.transferredBefore = some 20050805) ∧ (w.asset = some .shares) ∧ (w.lawBefore = some 7837) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ listing := some .unlisted, transferredBefore := some 20050805, asset := some .shares, lawBefore := some 7837 }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2012두7400-3 (법원: lawful) -/
theorem «2012두7400-3_court_lawful_not_forced» : ∃ w : World, ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{}, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2012두7400-3_opposite_unlawful_not_forced» : ∃ w : World, ¬ (¬ Taxable w) := by
  refine ⟨{ asset := some .shares, listing := some .unlisted, lawBefore := some 7837 }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 2014두12116-1 (법원: lawful) -/
theorem «2014두12116-1_court_lawful_not_forced» : ∃ w : World, (w.lawBefore = some 10408) ∧ (w.asset = some .shares) ∧ (w.decreeValid) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ lawBefore := some 10408, asset := some .shares, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «2014두12116-1_opposite_unlawful_not_forced» : ∃ w : World, (w.lawBefore = some 10408) ∧ (w.asset = some .shares) ∧ (w.decreeValid) ∧ ¬ (¬ Taxable w) := by
  refine ⟨{ listing := some .unlisted, lawBefore := some 10408, asset := some .shares, decreeValid := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

/-! ## 97누17674-1 (법원: unlawful) -/
theorem «97누17674-1_opposite_lawful_not_forced» : ∃ w : World, (w.lawBefore = some 4803) ∧ (w.transferDate = some 19881224) ∧ (w.asset = some .land) ∧ (w.realEstateBusiness) ∧ ¬ (Taxable w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ lawBefore := some 4803, transferDate := some 19881224, asset := some .land, realEstateBusiness := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «97누17674-1_opposite_lawful_forced0» (w : World) (h0 : w.lawBefore = some 4803) (h1 : w.transferDate = some 19881224) (h2 : w.asset = some .land) (h3 : w.realEstateBusiness) : LandItem w := by
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle, h0, h1, h2, h3]

theorem «97누17674-1_court_unlawful_forced1» (w : World) (h0 : w.lawBefore = some 4803) (h1 : w.transferDate = some 19881224) (h2 : w.asset = some .land) (h3 : w.realEstateBusiness) : ¬ Taxable w := by
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle, h0, h1, h2, h3]

/-! ## 98두205-1 (법원: unlawful) -/
theorem «98두205-1_opposite_lawful_not_forced» : ∃ w : World, (w.lawBefore = some 4803) ∧ (w.asset = some .relocationRight) ∧ (¬ w.aimsAtRealty) ∧ ¬ (Taxable w) ∧ ¬ (LandItem w) ∧ ¬ (RightItem w) ∧ ¬ (AccessoriesTaxable w) ∧ ¬ (ForeignCorpCharge w) := by
  refine ⟨{ lawBefore := some 4803, asset := some .relocationRight, aimsAtRealty := False, realEstateBusiness := True }, ?_⟩
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle]

theorem «98두205-1_court_unlawful_forced0» (w : World) (h0 : w.lawBefore = some 4803) (h1 : w.asset = some .relocationRight) (h2 : ¬ w.aimsAtRealty) : ¬ Taxable w := by
  simp [Taxable, LandItem, RightItem, AccessoriesTaxable, RelocationCharge, ShareItem, ListedShareCharge, OldKosdaqCharge, UnlistedShareCharge, ForeignCorpCharge, BusinessExcluded, MajorShareholder, Since, OldArticle, h0, h1, h2]

#print axioms «97누17674-1_opposite_lawful_forced0»
