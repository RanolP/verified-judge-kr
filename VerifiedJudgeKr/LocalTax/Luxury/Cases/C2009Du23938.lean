import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2012-02-09 선고 2009두23938 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-02-09_2009두23938.md` (sha256 `df8caa356e98d729…`).
문장 대장: `docs/lux13/ledger/2009두23938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2009Du23938

namespace I1

/-!
## 쟁점 2009두23938-1 — 보정용

법원의 결론: 중과하지 않는다
[s11] 원문: "원고의 이 사건 부동산 취득에 대하여는 고급오락장 취득에 따른 취득세 중과세를 할 수 없다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: venue_prompt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제112조 제2항 제4호" -/
  f1 : w.lawBefore = some 7843
  /-- [s11] 원문: "취득세 중과세" -/
  f2 : w.tax = .acquisition
  /-- [s11] 원문: "고급오락장 취득에 따른 취득세 중과세" -/
  f3 : w.ground = .entertainment
  /-- [s10] 원문: "이 사건 부동산을 취득할 당시 그 일부가 고급오락장으로 사용되고 있었지만" -/
  f4 : w.operating = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "기존 건물을 철거하고 주상복합건물을 신축·분양하는 사업(이하 ‘이 사건 사업’이라 한다)을 진행하기 위하여 그 취득 5개월 전부터 여러 차례 교통영향평가서를 작성하여 관할관청에 제출하였고" -/
  a1 : w.promptOtherUse
  /-- [s10] 원문: "주식회사 대길공영은 바로 위 계약에 따라 철거공사를 착공하여 비록 그 시기는 명확하지 않지만 이를 모두 완료하였음을 알 수 있다" -/
  a2 : w.changedShortly

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact .venuePrompt hf.f3 hf.f2 (by simp [LawV, inForce, hf.f1]) ha.a1 ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    operating := true
    promptOtherUse := True
    changedShortly := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2009Du23938
