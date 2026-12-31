import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1995-06-16 선고 95누2395 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-16_95누2395.md` (sha256 `c72b441385be4429…`).
문장 대장: `docs/metro13/ledger/95누2395.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C95Nu2395

namespace I1

/-!
## 쟁점 95누2395-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "이러한 원심의 판단은 당원의 위와 같은 견해에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: housing_swap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "등록세를 중과한 피고의 이 사건 부과처분" -/
  f4 : w.tax = .registration
  /-- [s10] 원문: "주택건설촉진법 제6조에 의하여 등록된 주택건설사업자인 원고가 1992.8.10. 주택건설용으로 취득한" -/
  f5 : w.housing = true
  /-- [s10] 원문: "주택건설촉진법 제6조에 의하여 등록된 주택건설사업자인 원고가 1992.8.10. 주택건설용으로 취득한" -/
  f6 : w.acqDate = some 19920810
  /-- [s10] 원문: "전체의 택지로 한 주택건설사업계획의 승인을 얻어 같은 해 3.14. 그 지상에 주택건설을 착수하고" -/
  f7 : w.housingStart = some 19930314
  /-- [s10] 원문: "1993.1.20. 소외 부산직할시도시개발공사 소유인 인접토지인 원심판결 토지 별지 제2목록 기재 6필지 합계 10,986.2평방미터와 교환한 후" -/
  f8 : w.housingSwap = some true
  /-- [s10] 원문: "주택건설용으로 취득한" -/
  f9 : w.optionalWelfare = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "토지의 효율적 이용을 위하여 주택건설용으로 취득한 토지 중 일부의 토지를 인접토지와 서로 교환하여" -/
  a1 : w.swapFit

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Removed w := by
  exact Or.inr (Or.inr (Or.inr ⟨hf.f4, hf.f5, hf.f9, ⟨19920810, 19930314, hf.f6, hf.f7, by decide, by decide, by decide⟩, Or.inr ⟨hf.f8, ha.a1⟩⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    housing := true
    acqDate := some 19920810
    housingStart := some 19930314
    housingSwap := some true
    swapFit := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C95Nu2395
