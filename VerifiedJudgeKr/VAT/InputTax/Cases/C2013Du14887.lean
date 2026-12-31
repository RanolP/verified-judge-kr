import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-11-28 선고 2013두14887 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2013두14887.md` (sha256 `532eec09a0646f92…`).
문장 대장: `docs/vat17/ledger/2013두14887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du14887

namespace I1

/-!
## 쟁점 2013두14887-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s12] 원문: "이 사건 매입세액이 매입세액 불공제대상에 해당한다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: entertainment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 오로지 거래처의 접대를 목적으로 골프회원권을 구입한" -/
  f1 : w.spentFor = some .entertainClients
  /-- [s10] 원문: "주식회사 엔씨비네트워크로부터 골프회원권을 270,000,000원(공급가액 245,454,545원, 부가가치세 24,545,455원)에 매입" -/
  f2 : w.bookedAsAsset = some true
  /-- [s10] 원문: "2009. 1. 29. 주식회사 엔씨비네트워크로부터 골프회원권을" -/
  f3 : w.supplyYear = some 2009

theorem holding (w : World) (hf : Findings w) : EntertainmentCost w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spentFor := some .entertainClients
    bookedAsAsset := some true
    supplyYear := some 2009 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2013Du14887
