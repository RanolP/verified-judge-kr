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

**미증명** (other): 이 판결의 법리(미국법인의 국내 미등록 특허권 대가는 한·미 조세조약상 국내원천소득이 될 수 없다)는 대법원 2025. 9. 18. 선고 2021두59908 전원합의체 판결이 2005두8641 판결을 들어 변경했다. 변경된 법리로는 특허기술이 국내 제조·판매에 사실상 쓰인 대가인지에 따라 결론이 달라지는데 그 점의 독립한 인정사실이 없다. s10에 "특허기술을 대한민국에서 사용한 대가로 지급된 것은 아니고"라는 구절이 있으나 다툰 결론 그 자체이고, 미국 내 특허실시권의 침해라는 속지주의 이유와 묶여 있으며, 같은 문장은 원고가 제품의 제조과정에서 그 기술을 썼다고 적는다. (나)목 노하우 주장을 배척한 부분(s9, s10)은 바뀌지 않았지만 그것만으로는 이 쟁점의 결론이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "I.P. Global이 특허실시권을 보유하고 있는 이 사건 특허기술이 대한민국에 특허권으로 등록되지 아니한" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s10] 원문: "한미조세협약 제6조 제3항, 제14조 제4항" -/
  f3 : w.claimed = some .us
  /-- [s10] 원문: "원고가 DECA를 통하여 I.P. Global에게 지급한 위 실시료 및 화해금" -/
  f4 : w.asserted = .royalty
  /-- [s10] 원문: "I.P. Global이 특허실시권을 보유하고 있는 이 사건 특허기술" -/
  f5 : w.object = .patent ∨ w.object = .knowhow

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "공개된 이 사건 특허기술" -/
  a1 : ¬ w.secretInfo

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent
    secretInfo := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2005Du8641
