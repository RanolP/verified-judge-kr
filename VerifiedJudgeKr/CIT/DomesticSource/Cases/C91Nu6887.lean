import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1992-05-12 선고 91누6887 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_91누6887.md` (sha256 `9baa0a17bfa8f0b6…`).
문장 대장: `docs/cit93/ledger/91누6887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C91Nu6887

namespace I1

/-!
## 쟁점 91누6887-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "필립스석유주식회사 (이하 필립스라 약칭한다)는 폴리프로필렌이라는 물질에 대한 특허권" -/
  f1 : w.object = .patent
  /-- [s7] 원문: "미국법인" -/
  f2 : w.claimed = some .us
  /-- [s7] 원문: "특허권의 사용료" -/
  f3 : w.asserted = .royalty
  /-- [s7] 원문: "위 특허권이 미국에 등록된 것이어서" -/
  f4 : w.patentUnregisteredInKR = true
  /-- [s12] 원문: "현지법인이 필립스사에 지급한 이 사건 특허사용료" -/
  f5 : w.paidInKR = false

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f3, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f1, hf.f2, hf.f4, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .patent
    claimed := some .us
    asserted := .royalty
    patentUnregisteredInKR := true
    paidInKR := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C91Nu6887
