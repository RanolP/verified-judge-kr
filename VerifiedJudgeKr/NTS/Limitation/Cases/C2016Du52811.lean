import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2017-01-12 선고 2016두52811 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-01-12_2016두52811.md` (sha256 `6e50706c1229dc61…`).
문장 대장: `docs/nts26/ledger/2016두52811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2016Du52811

namespace I1

/-!
## 쟁점 2016두52811-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "심리한 후 이 사건 부가가치세 부과처분에 대하여 구 국세기본법 제26조의2 제1항 제1호가 규정한 10년의 부과제척기간이 적용되는지를 판단하였어야 했다"

**미증명** (court_undetermined): 대법원은 조세수입 감소의 인식(awareRevenueLoss)이 있었는지를 원심이 심리하지 않았다는 이유로 파기환송했고, 10년 기간이 적용되는지, 처분이 기간 안인지 결론을 내지 않았다. 신고기한·기산일·처분일 날짜도 판결문에 없다. 그 인식이 없으면 부정행위 포탈 요건을 갖추지 못한다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 부가가치세 부과처분" -/
  f1 : w.tax = .vat
  /-- [s14] 원문: "원고가 소외 회사로부터 실물거래 없이 허위로 발행된 이 사건 세금계산서를 교부받고 그 매입세액을 공제하여 부가가치세를 신고한 사실" -/
  f2 : w.liable = .taxpayer
  /-- [s14] 원문: "피고 화성세무서장이 그 매입세액의 공제를 부인한 이 사건 부가가치세 부과처분" -/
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

end VJK.NTS.Limitation.Cases.C2016Du52811
