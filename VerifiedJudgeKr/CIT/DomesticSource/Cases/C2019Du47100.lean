import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-02-24 선고 2019두47100 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-24_2019두47100.md` (sha256 `c91a1569677c8c55…`).
문장 대장: `docs/cit93/ledger/2019두47100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2019Du47100

namespace I1

/-!
## 쟁점 2019두47100-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s26] 원문: "법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 한·미 조세협약이 적용 대상 조약이라는 직접 문장이 인정사실·원심 소개·판단 문장에 없다(`claimed = .us`). 종전 근거는 s10의 "법률에 따라 설립된 미국법인"(국적)뿐이고, 한미조세협약을 드는 문장은 법령·법리 문장(s19, s22-s24)이며 판단 문장 s26은 "조세조약"이라고만 한다. 원심 서울고법 2019누10098은 PRECEDENT_KR에서 확인 못 함.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s11] 원문: "이 사건 사용료를 지급하고" -/
  f4 : w.asserted = .royalty
  /-- [s25] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f5 : w.object = .patent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두47100-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s29] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: listed_right_fee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "기타소득으로서 국내원천소득에 해당한다는 피고의 주장" -/
  f1 : w.asserted = .other
  /-- [m1] 원문: "구 법인세법(2015. 12. 15. 법률 제13555호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 13555
  /-- [s25] 원문: "이 사건 사용료 중 국내 미등록 특허권에 대한 사용료" -/
  f3 : w.object = .patent
  /-- [s25] 원문: "이 사건 사용료 중 국내 미등록 특허권에 대한 사용료" -/
  f4 : w.patentUnregisteredInKR = true
  /-- [s25] 원문: "이 사건 사용료 중 국내 미등록 특허권에 대한 사용료" -/
  f5 : w.rightFee = true

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  intro h
  simp only [Source, hf.f1] at h
  exact h.1 (Or.inr (Or.inl ⟨hf.f5, Or.inr ⟨hf.f3, Or.inr (by simp [Has, hf.f2])⟩⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .other
    lawBefore := some 13555
    object := .patent
    patentUnregisteredInKR := true
    rightFee := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2019Du47100
