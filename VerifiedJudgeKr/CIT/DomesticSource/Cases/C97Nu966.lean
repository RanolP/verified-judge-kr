import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1997-12-09 선고 97누966 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-09_97누966.md` (sha256 `a92ae7ae855b399e…`).
문장 대장: `docs/cit93/ledger/97누966.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C97Nu966

namespace I1

/-!
## 쟁점 97누966-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s12] 원문: "국내원천소득으로 볼 수 없다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: damages_claim_not_asset
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "손해배상금 등을 지급받은" -/
  f1 : w.asserted = .assetDamages
  /-- [s11] 원문: "소외 회사가 가지는 손해배상청구권" -/
  f2 : w.relatedAsset = .damagesClaim

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f1, AssetDamagesSource, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .assetDamages
    relatedAsset := .damagesClaim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C97Nu966
