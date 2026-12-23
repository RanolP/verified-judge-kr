import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2014-02-27 선고 2013두19516 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2013두19516.md` (sha256 `242e429955326351…`).
문장 대장: `docs/nts26/ledger/2013두19516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du19516

namespace I1

/-!
## 쟁점 2013두19516-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 10년의 부과제척기간이 적용되는지에 관하여 결론을 내지 않았다. 원고에게 국가의 조세수입 감소를 가져온다는 인식이 있었는지를 원심이 심리하지 않았다는 이유로 파기환송했다(s11, s12). 원심의 '사기 기타 부정한 행위로 환급·공제받은 경우' 판단은 수긍되지 않았으므로 판단 전제로 받지 않았다. 과세기간·신고기한·처분일도 판결문에 없다. 이 사안에서 부정행위 포탈 요건이 서려면 조세수입 감소의 인식이 있어야 한다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부가가치세 부과처분" -/
  f1 : w.tax = .vat
  /-- [s8] 원문: "허위의 도급계약서를 작성한 다음, 소외 회사로부터 공급가액 합계 7억 1,000만 원인 이 사건 세금계산서를 교부받고 그 매입세액을 공제하여 부가가치세를 신고한 사실" -/
  f2 : w.falseInvoiceCredit = true
  /-- [s8] 원문: "피고가 그 매입세액의 공제를 부인하여 한 이 사건 부가가치세 부과처분" -/
  f3 : w.levy = .principal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FraudEvasion w → w.awareRevenueLoss := by
  intro h
  have _ := hf.f3
  exact h.2.2 hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    falseInvoiceCredit := true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du19516
