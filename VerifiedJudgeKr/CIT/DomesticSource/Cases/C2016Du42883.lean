import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2018-12-27 선고 2016두42883 (법인세징수및부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-27_2016두42883.md` (sha256 `bec8002330bd6525…`).
문장 대장: `docs/cit93/ledger/2016두42883.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2016Du42883

namespace I1

/-!
## 쟁점 2016두42883-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s12] 원문: "위 조세협약을 적용할 수 없다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "「대한민국과 아일랜드 간의 소득 및 양도소득에 대한 조세의 이중과세회피와 탈세방지를 위한 협약」" -/
  f1 : w.claimed = some .ireland
  /-- [s10] 원문: "미국법인인 Intellectual Ventures Global Licensing" -/
  f2 : w.ownerState = some .us
  /-- [s22] 원문: "IV US에 실질적으로 귀속된 이 사건 사용료" -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s10] 원문: "실질귀속자는 IV IL의 지배회사로서 미국법인인" -/
  a2 : w.otherControls
  /-- [s10] 원문: "이러한 형식과 실질의 괴리는 오로지" -/
  a3 : w.avoidancePurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w := by
  refine not_shielded_of_states (s := .ireland) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_)
  simp [hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .ireland
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두42883-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s22] 원문: "나머지 사용료에 대응하는 부분은 위법하다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제10423호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 10423
  /-- [s22] 원문: "국내에 등록된 특허권의 사용료에 해당하는 부분만" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s22] 원문: "IV US에 실질적으로 귀속된" -/
  f3 : w.claimed = some .us
  /-- [s22] 원문: "이 사건 사용료" -/
  f4 : w.asserted = .royalty
  /-- [s22] 원문: "특허권의 사용료" -/
  f5 : w.object = .patent

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f5, hf.f2, hf.f3, Has, hf.f1]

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

end I2

end VJK.CIT.DomesticSource.Cases.C2016Du42883
