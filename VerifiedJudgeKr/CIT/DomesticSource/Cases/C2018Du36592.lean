import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-02-10 선고 2018두36592 (원천징수법인세환급거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2022-02-10_2018두36592.md` (sha256 `9328cf60b865ab48…`).
문장 대장: `docs/cit93/ledger/2018두36592.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du36592

namespace I1

/-!
## 쟁점 2018두36592-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s26] 원문: "국내원천소득에 해당하지 않는다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제13555호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 13555
  /-- [s26] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s8] 원문: "미합중국(이하 ‘미국’이라 한다) 법률에 따라 설립된 미국법인" -/
  f3 : w.claimed = some .us
  /-- [s9] 원문: "이 사건 사용료를 지급하고" -/
  f4 : w.asserted = .royalty
  /-- [s26] 원문: "특허권에 대한 사용료" -/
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

end I1

namespace I2

/-!
## 쟁점 2018두36592-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "원심판결을 파기하고 사건을 다시 심리·판단하도록"

**미증명** (court_undetermined): 대법원은 비공개 정보를 국내에서 사용하고 대가를 지급하였"다면" 국내원천이라는 법리만 밝히고 파기환송했다. 실제 사용 여부가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "미국에서 특허출원 상태에 있는 발명, 미국에서 가출원된 발명" -/
  f1 : w.asserted = .royalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2018Du36592
