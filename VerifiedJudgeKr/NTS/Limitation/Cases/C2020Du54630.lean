import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2021-04-29 선고 2020두54630 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-04-29_2020두54630.md` (sha256 `a23334093f9f7116…`).
문장 대장: `docs/nts26/ledger/2020두54630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2020Du54630

namespace I1

/-!
## 쟁점 2020두54630-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "추가로 심리하여 이 사건 소득에 관한 소득세의 부과제척기간을 확정한 다음 그 경과 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 법원은 2009년에 원고에게 근로소득 외에 다른 소득이 있는지, 급여에 관하여 연말정산으로 소득세가 납부되었는지(w.wageOnlySettled)를 원심이 심리하지 않았다는 이유로 파기환송했다. 그에 따라 기간이 5년인지 7년인지, 2016. 6. 7. 처분이 기간 안인지를 정하지 않았다. 소득금액변동통지에 따른 추가신고·납부기한(2015. 6. 30.)이 판결문에 나오므로 w.startShift = none(전체 부재)도 전제로 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고에게 2009년 귀속 종합소득세 204,344,940원(가산세 포함)" -/
  f1 : w.tax = .income
  /-- [s12] 원문: "2009년 귀속 종합소득세 204,344,940원(가산세 포함)" -/
  f2 : w.levy = .principal
  /-- [s12] 원문: "2016. 6. 7. 원고에게 2009년 귀속 종합소득세" -/
  f3 : w.liable = .taxpayer
  /-- [s12] 원문: "2016. 6. 7. 원고에게" -/
  f4 : w.assessed = 20160607
  /-- [s10] 원문: "2015. 4. 6. 2009년 사외유출된 법인자금 중 407,235,267원과 2011년 사외유출된 법인자금 167,212,000원을 원고에 대한 인정상여로 각각 소득처분하였다" -/
  f5 : w.disposedOn = some 20150406
  /-- [s19] 원문: "종합소득세 법정신고기한인 2010. 5. 31.까지" -/
  f6 : w.filingDue = 20100531
  /-- [s19] 원문: "종합소득세 법정신고기한인 2010. 5. 31.까지 과세표준신고서를 제출하지 않고" -/
  f7 : w.filedInTime = false
  /-- [s22] 원문: "원고가 2009년에 이 사건 소득 이외에도 주식회사 에이치에스바이오팜과 주식회사 화성바이오팜으로부터 각각 급여를 지급받은 사실이 인정된다" -/
  f8 : w.noOtherIncome = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.regime = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20160607
    disposedOn := some 20150406
    filingDue := 20100531
    filedInTime := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2020Du54630
