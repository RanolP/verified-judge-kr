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

이 판결이 스스로 세운 법리로 증명함: charter_sale, installment_nominal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 선박에 관한 국적취득조건부 나용선계약" -/
  f1 : w.method = .conditionalCharter
  /-- [s10] 원문: "매월 72회에 걸쳐 분할하여 지급하되" -/
  f2 : w.installments = some 72
  /-- [s10] 원문: "현재가치할인차금을 계상하지 아니한" -/
  f3 : w.pvDiscountBooked = false
  /-- [s10] 원문: "용선기간인 1999. 10. 30.부터" -/
  f4 : w.installmentsFrom = some 19991030
  /-- [s10] 원문: "2005. 10. 30.까지 매월 72회에 걸쳐 분할하여 지급하되" -/
  f5 : w.installmentsTo = some 20051030

theorem holding (w : World) (hf : Findings w) : InterestIncluded w := by
  exact ⟨Or.inr hf.f1, ⟨72, 19991030, 20051030, hf.f2, by decide, hf.f4, hf.f5, by decide⟩, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .conditionalCharter
    installments := some 72
    pvDiscountBooked := false
    installmentsFrom := some 19991030
    installmentsTo := some 20051030 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2006Du18270
