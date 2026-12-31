import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1996-09-24 선고 95누15438 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-24_95누15438.md` (sha256 `6ac0d6fa1b40154c…`).
문장 대장: `docs/cit93/ledger/95누15438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C95Nu15438

namespace I1

/-!
## 쟁점 95누15438-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: damages_claim_not_asset
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "손해배상금 합계" -/
  f1 : w.asserted = .assetDamages
  /-- [s8] 원문: "원고를 상대로 국내에 손해배상 청구소송을 제기하여" -/
  f2 : w.relatedAsset = .damagesClaim
  /-- [s8] 원문: "국내에는 사업장을 두고 있지 아니한 외국법인" -/
  f3 : w.hasKRPE = some false

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  intro h
  simp [Source, AssetDamagesSource, hf.f1, hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .assetDamages
    relatedAsset := .damagesClaim
    hasKRPE := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C95Nu15438
