import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2017-01-12 선고 2016두49679 (부가가치세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2017-01-12_2016두49679.md` (sha256 `4f42a4e11dc1275b…`).
문장 대장: `docs/vat21/ledger/2016두49679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2016Du49679

namespace I1

/-!
## 쟁점 2016두49679-1 — 검증용(사후 검증)

법원의 결론: 영세율을 적용하지 않는다
[s14] 원문: "위와 같은 원심의 판단은 앞에서 본 규정과 법리에 기초한 것으로서"

이 판결이 스스로 세운 법리로 증명함: domestic_needs_lc
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "내국신용장이나 구매확인서를 교부받지는 아니한 사실" -/
  f1 : w.localCredit = some .absent
  /-- [s12] 원문: "‘특수용담배’를 주식회사 유일마린 등 도매업체들(이하 ‘이 사건 거래업체들’이라 한다)에 ‘수출용’으로 판매한 사실" -/
  f2 : w.goods = some true
  /-- [s12] 원문: "주식회사 유일마린 등 도매업체들" -/
  f3 : w.recipient = some .domesticDealer
  /-- [s13] 원문: "국내업체인 이 사건 거래업체들에" -/
  f4 : w.outbound = some .domestic

theorem holding (w : World) (hf : Findings w) : ¬ ZeroRated w := by
  simp [ZeroRated, ExportSupply, LocalCreditSupply, OverseasService, ForeignEarning, RecipientQualifies, GovSupply,
    ProcessingService, OtherGround, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    localCredit := some .absent
    goods := some true
    recipient := some .domesticDealer
    outbound := some .domestic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2016Du49679
