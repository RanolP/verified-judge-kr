import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-02-10 선고 2019두50946 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-10_2019두50946.md` (sha256 `ecf6316c5e971979…`).
문장 대장: `docs/cit93/ledger/2019두50946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2019Du50946

namespace I2

/-!
## 쟁점 2019두50946-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s33] 원문: "판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제13555호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 13555
  /-- [s33] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s9] 원문: "법률에 따라 설립된 미국법인" -/
  f3 : w.claimed = some .us
  /-- [s12] 원문: "이 사건 사용료에는" -/
  f4 : w.asserted = .royalty
  /-- [s33] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f5 : w.object = .patent

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f5, hf.f2, hf.f3, Has, Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13555
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두50946-3 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s38] 원문: "법인세법상 기타소득에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 과세관청은 국내 미등록 특허 사용대가가 구 법 제93조 제10호 (차)목의 기타소득이라고 주장했고, 법원은 8호 사용료소득에 해당함이 명백하다며 배척했다. 규칙에는 (차)목과 소득구분 사이의 우선순위가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "기타소득으로서 국내원천소득에 해당한다고 주장하였으나" -/
  f1 : w.asserted = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.DomesticSource.Cases.C2019Du50946
