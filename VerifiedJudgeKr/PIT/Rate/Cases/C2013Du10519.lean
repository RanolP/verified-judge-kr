import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-10-11 선고 2013두10519 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-11_2013두10519.md` (sha256 `44da7f9ebc2af912…`).
문장 대장: `docs/pit104/ledger/2013두10519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2013Du10519

namespace I1

/-!
## 쟁점 2013두10519-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s14] 원문: "이에 대하여는 구 소득세법 제104조 제1항 제3호 소정의 미등기 양도자산에 관한 중과세율을 적용하여야 한다"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "구 소득세법 제104조 제1항 제3호 소정의 미등기 양도자산에 관한 중과세율을 적용할 수 없다는 이유로 이 사건 처분의 양도소득세 본세에 관한 부분 중 구 소득세법 제104조 제1항 제2호 소정의 보유기간 1년 미만인 자산에 대한 양도소득세율 36%를 적용하여 산정한 세액의 범위를 초과하는 부분이 위법하다고 판단하였으니" -/
  f1 : w.applied = .unregistered
  /-- [s13] 원문: "원고는 2002. 8. 2. 소외 1과 소외 3이 있는 자리에서 소외 3으로부터 잔금 21억 원을 지급받아" -/
  f2 : w.transferDate = some 20020802
  /-- [s14] 원문: "원고 명의의 소유권이전등기를 하지 아니한 채 곧바로 소외 3에게 소유권이전등기를 마쳐 주었으므로" -/
  f3 : w.reg = .absent
  /-- [s14] 원문: "소외 1에게 잔금을 완납함으로써" -/
  f4 : w.pricePaid = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 계속하여 제1 매매계약상 권리의무관계 내지 매수인의 지위를 그대로 유지하고 있었던 이상 이는 부동산을 취득할 수 있는 권리의 양도가 아니라 부동산의 양도에 해당하고" -/
  a1 : w.buyer = .kept

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Applies w := by
  rw [applies_unregistered hf.f1]
  refine ⟨?_, Or.inr (Or.inr (Or.inr (Or.inl ha.a1))), ?_, ?_⟩
  · simp [Since, hf.f2]
  · simp [Registered, hf.f3]
  · simp [RegImpossible, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20020802
    buyer := .kept }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2013Du10519
