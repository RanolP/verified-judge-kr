import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-06-19 선고 2016두51689 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-19_2016두51689.md` (sha256 `c4ab844dc0ab97e3…`).
문장 대장: `docs/gift45/ledger/2016두51689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du51689

namespace I1

/-!
## 쟁점 2016두51689-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "조세회피목적에 관한 법리를 오해하여 필요한 심리를 다하지 아니한 잘못이 있다"

**미증명** (court_undetermined): 법원은 누진세율 적용을 회피할 목적이 '없었다고 볼 여지가 크다'고만 하고(s21) 원심이 이를 구체적으로 심리·판단하지 않았다며 파기환송했다(s23, s24). 조세회피 목적이 없다고 단정한 구절이 없어 ¬ w.avoidance를 전제로 받을 수 없고 Excepted w를 끌어낼 수 없다. 본문 요건과 단서가 있는 버전이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s9] 원문: "2008. 5. 26. 명의개서를 마쳤다" -/
  f2 : w.regDate = some 20080526
  /-- [s9] 원문: "소외 1 회사 발행 주식 합계 136,500주" -/
  f3 : w.asset = .share
  /-- [s9] 원문: "명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고와 선정자 5가 이 사건 주식을 명의신탁하게 된 것은" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ Has w 4283 19910101 := by
  have _ := hf.f2
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f3]
  · simp [Recorded, hf.f4]
  · simp [Has, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    regDate := some 20080526
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2016Du51689
