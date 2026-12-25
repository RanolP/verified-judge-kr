import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2009-01-30 선고 2006두18270 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-01-30_2006두18270.md` (sha256 `425d96b45a1ebd13…`).
문장 대장: `docs/cit41/ledger/2006두18270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2006Du18270

namespace I1

/-!
## 쟁점 2006두18270-1 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s11] 원문: "이러한 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: installment_nominal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "매월 72회에 걸쳐 분할하여 지급하되" -/
  f2 : w.deferredPayment = true
  /-- [s10] 원문: "현재가치할인차금을 계상하지 아니한" -/
  f3 : w.pvDiscountBooked = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 선박에 관한 국적취득조건부 나용선계약은 법인세법상 장기할부조건부 매매와 동일하게 취급하여야 한다" -/
  a1 : w.method = .purchase

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : InterestIncluded w := by
  exact ⟨ha.a1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .purchase
    deferredPayment := true
    pvDiscountBooked := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2006Du18270
