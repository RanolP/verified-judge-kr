import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2014-12-11 선고 2013두9670 (법인세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2013두9670.md` (sha256 `68035dcf2e99960a…`).
문장 대장: `docs/cit93/ledger/2013두9670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2013Du9670

namespace I1

/-!
## 쟁점 2013두9670-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s17] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제10423호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 10423
  /-- [s16] 원문: "국내에 등록하지 않고 미국에서만 등록하거나 등록을 위하여 출원한 특허발명" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s15] 원문: "미국법인인 원고" -/
  f3 : w.claimed = some .us
  /-- [s16] 원문: "특허발명의 사용대가로 지급받은 이 사건 소득" -/
  f4 : w.asserted = .royalty
  /-- [s16] 원문: "국내에 등록하지 않고 미국에서만 등록하거나 등록을 위하여 출원한 특허발명" -/
  f5 : w.object = .patent

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f5, hf.f2, hf.f3, Has, Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2013Du9670
