import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-02-26 선고 2014두42001 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-02-26_2014두42001.md` (sha256 `d7cd68dc6bfe4b57…`).
문장 대장: `docs/nts26/ledger/2014두42001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2014Du42001

namespace I1

/-!
## 쟁점 2014두42001-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "심리한 후 이 사건 부가가치세 부과처분에 대하여 구 국세기본법 제26조의2 제1항 제1호가 규정한 10년의 부과제척기간이 적용되는지를 판단하였어야 했다"

**미증명** (court_undetermined): 대법원은 조세수입 감소의 인식(awareRevenueLoss)이 있었는지를 원심이 심리하지 않았다는 이유로 파기환송했고, 10년 기간이 적용되는지, 처분이 기간 안인지 결론을 내지 않았다. 신고기한·기산일·처분일 날짜도 판결문에 없다. 그 인식이 없으면 부정행위 포탈 요건을 갖추지 못한다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 부가가치세 부과처분" -/
  f1 : w.tax = .vat
  /-- [s17] 원문: "원고가 주식회사 라이거시스템즈로부터 그 세금계산서상의 공급자와 실제 공급자가 다르게 기재된 ‘사실과 다른 세금계산서’에 해당하는 이 사건 세금계산서를 교부받고 그 매입세액을 공제하여 부가가치세를 신고한 사실" -/
  f2 : w.liable = .taxpayer
  /-- [s17] 원문: "피고가 그 매입세액의 공제를 부인하여 한 이 사건 부가가치세 부과처분" -/
  f3 : w.falseInvoiceCredit = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.awareRevenueLoss → ¬ FraudEvasion w := by
  exact fun h => not_fraudEvasion_of_unaware w hf.f1 hf.f3 h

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

end VJK.NTS.Limitation.Cases.C2014Du42001
