import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2009-07-23 선고 2009도3712 (사기·공문서변조·변조공문서행사·부동산실권리자명의등기에관한법률위반·특정경제범죄가중처벌등에관한법률위반(배임)·특정경제범죄가중처벌등에관한법률위반(사기)·사문서위조·위조사문서행사·공정증서원본부실기재·부실기재공정증서원본행사·위증)

원문: precedent-kr `형사/대법원/대법원_2009-07-23_2009도3712.md` (sha256 `b9d94d50f521eb98…`).
문장 대장: `docs/agg3/ledger/2009도3712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do3712

namespace I1

/-!
## 쟁점 2009도3712-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s52] 원문: "제3조 제1항 제2호에 해당하게 되는 결론에는 영향이 없고"

**미증명** (no_facts): 행위일을 말하는 구절이 없고, 여러 아파트에 관한 배임이 하나의 죄라는 구절도 없다. 각 대출액·아파트가액·대항력 있는 임대차보증금도 제1심 범죄일람표에만 있어, 다툰 액수인 부족분 합계(53,295만 원 상당)를 재료에서 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s35] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(배임)의 점" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "광주고법 2009. 4. 9. 선고" -/
  f3 : w.lowerOn = some 20090409
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.endedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedNotBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "유죄를 선고하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    lowerOn := some 20090409
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009Do3712
