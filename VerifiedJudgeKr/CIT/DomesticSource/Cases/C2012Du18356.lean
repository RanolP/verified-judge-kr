import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2014-11-27 선고 2012두18356 (원천징수법인세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-11-27_2012두18356.md` (sha256 `16716ef6f8ef2fd9…`).
원심: 서울고등법원 2012-07-11 선고 2012누8382, precedent-kr `세무/하급심/서울고등법원_2012-07-11_2012누8382.md` (sha256 `41735b826e614973…`).
문장 대장: `docs/cit93/ledger/2012두18356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2012Du18356

namespace I1

/-!
## 쟁점 2012두18356-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s18] 원문: "원고의 경정청구를 거부한 이 사건 처분이 위법하다고 본 것은 결과적으로 정당"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국내에는 등록되지 아니하고 국외에서만 등록된 특허권의 사용대가" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [원심 서울고등법원 2012-07-11 선고 2012누8382 · a30] 원문: "대한민국과 미합중국 간 국내원천소득 구분에 관하여는 한미조세협약이 법인세법에 우선하여 적용된다"
  상급심이 수긍함: [s14] "조세조약이 우선하여 적용된다" -/
  f3 : w.claimed = some .us
  /-- [s12] 원문: "국외에서만 등록된 특허권의 사용대가인" -/
  f4 : w.asserted = .royalty
  /-- [s12] 원문: "국내에는 등록되지 아니하고 국외에서만 등록된 특허권의 사용대가" -/
  f5 : w.object = .patent

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f5, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2012Du18356
