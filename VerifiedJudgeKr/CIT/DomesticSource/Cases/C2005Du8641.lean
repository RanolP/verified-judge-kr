import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2007-09-07 선고 2005두8641 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-07_2005두8641.md` (sha256 `8ca0a34dbd4909ca…`).
문장 대장: `docs/cit93/ledger/2005두8641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2005Du8641

namespace I1

/-!
## 쟁점 2005두8641-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s10] 원문: "원심의 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: knowhow_secret, territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제7005호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 7005
  /-- [s10] 원문: "I.P. Global이 특허실시권을 보유하고 있는 이 사건 특허기술이 대한민국에 특허권으로 등록되지 아니한" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s10] 원문: "미국법인인 I.P. Global" -/
  f3 : w.claimed = some .us
  /-- [s10] 원문: "원고가 DECA를 통하여 I.P. Global에게 지급한 위 실시료 및 화해금" -/
  f4 : w.asserted = .royalty
  /-- [s10] 원문: "I.P. Global이 특허실시권을 보유하고 있는 이 사건 특허기술" -/
  f5 : w.object = .patent ∨ w.object = .knowhow

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "공개된 이 사건 특허기술" -/
  a1 : ¬ w.secretInfo

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  rcases hf.f5 with h | h
  · simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, h, hf.f2, hf.f3]
  · simp [Source, hf.f4, RoyaltySource, RoyaltyObject, h, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7005
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent
    secretInfo := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2005Du8641
