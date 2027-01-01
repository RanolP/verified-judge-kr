import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2018-02-28 선고 2015두2710 (소득금액변동통지취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2015두2710.md` (sha256 `e40108e43d718b88…`).
문장 대장: `docs/pit127/ledger/2015두2710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2015Du2710

namespace I1

/-!
## 쟁점 2015두2710-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "과소자본세제의 적용효과 및 조세조약의 소득구분 등에 관한 법리를 오해하여"

**미증명** (court_undetermined): 초과 이자가 조약상 배당이 아니라 이자라고 한 뒤, 그 전제에서 처분의 적법 여부를 다시 판단하라며 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 2015두2710-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s30] 원문: "구 법인세법 제98조에 따른 원천징수의무는 이미 성립하였다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: thincap_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고 지점은 2010 사업연도에 원고 본점으로부터의 차입금" -/
  f1 : w.lender = some .foreignHeadOffice
  /-- [s13] 원문: "금융업을 영위하고 있다" -/
  f2 : w.financialBusiness = true
  /-- [s30] 원문: "원고 본점의 출자지분의 6배를 초과한 사실" -/
  f3 : w.borrowedOverEquityTimes = some 6
  /-- [s30] 원문: "원고 본점에 지급한 이자" -/
  f4 : w.interestPaidToLender = true
  /-- [s14] 원문: "2010 사업연도" -/
  f5 : w.incomeYear = some 2010

theorem holding (w : World) (hf : Findings w) : ThinCapDutyArisen w := by
  refine ⟨hf.f1, ⟨6, 2010, hf.f3, hf.f5, ?_⟩, hf.f4⟩
  simp [thinCapMultiple, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lender := some .foreignHeadOffice
    financialBusiness := true
    borrowedOverEquityTimes := some 6
    interestPaidToLender := true
    incomeYear := some 2010 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2015Du2710
