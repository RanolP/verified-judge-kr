import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2011-06-10 선고 2008두17783 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-10_2008두17783.md` (sha256 `5f5d7fa07c7bdcd8…`).
문장 대장: `docs/acq10/ledger/2008두17783.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2008Du17783

namespace I1

/-!
## 쟁점 2008두17783-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s11] 원문: "구 지방세법 제111조 제5항 제5호를 근거로 위 실제 거래가격을 취득세 및 등록세의 과세표준으로 삼을 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: report_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2007. 12. 31. 법률 제8835호로 개정되기 전의 것) 제111조 제5항 제5호" -/
  f1 : w.lawBefore = some 8835
  /-- [s10] 원문: "실제 거래가격을 30,000,000원으로 한 부동산거래신고를 한 후" -/
  f2 : w.reportFiled = some true ∧ w.dealReportPrice = some 30000000
  /-- [s10] 원문: "사실상의 취득가격 630,000,000원을 과세표준으로 한 취득세 및 등록세 등의 부과처분" -/
  f3 : w.basis = some .actual ∧ w.basisAmount = some 630000000
  /-- [s10] 원문: "대금 730,000,000원에 매수하는 내용의 매매계약을 체결한 사실" -/
  f4 : w.cause = some .sale

theorem holding (w : World) (hf : Findings w) : ActualBarredOn w .report := by
  exact actualBarredOn_report w hf.f3.1 ⟨by simp [lawOff, hf.f1], 30000000, 630000000, hf.f2.2, hf.f3.2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8835
    reportFiled := some true
    dealReportPrice := some 30000000
    basis := some .actual
    basisAmount := some 630000000
    cause := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2008Du17783
