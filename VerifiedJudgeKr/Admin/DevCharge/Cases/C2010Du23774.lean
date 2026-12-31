import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2012-01-27 선고 2010두23774 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-01-27_2010두23774.md` (sha256 `e59b7d366deb1bbb…`).
문장 대장: `docs/devcharge5/ledger/2010두23774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2010Du23774

namespace I1

/-!
## 쟁점 2010두23774-1 — 보정용

법원의 결론: 실제 매입가액으로 산정하지 않는다(또는 다툰 단서의 취득이 아니다)
[s14] 원문: "이 사건 제1, 2토지의 매입가격은 개발이익이 상당부분 포함된 가격으로서 이를 부과개시시점 당시의 정상적인 거래가격이라고 할 수 없다고 판단하였다"

**미증명** (rule_gap): 순환: 다툰 것은 매입가격이 정상적인 거래가격인지 하나다. 그 평가(¬ normalPrice)를 전제로 받으면 결론을 되풀이할 뿐이다. 원심이 든 사정(개별공시지가에 정상지가상승분을 합친 금액의 8배 정도, 종료시점지가의 1.5배 남짓, 매도인이 요구하는 가격대로 매입)에서 이 평가를 끌어내는 규칙과 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "개발이익환수에 관한 법률 제10조 제3항 제5호" -/
  f1 : w.priceRegime = some .enumerated
  /-- [s14] 원문: "원고들이 개발부담금의 부과개시시점 이전에 이번일로부터 이 사건 제1, 2토지를 합계 240,000,000원에 매수한 사실은 인정되나" -/
  f2 : w.priceShown = some true
  /-- [s14] 원문: "이번일로부터 이 사건 제1, 2토지를 합계 240,000,000원에 매수한 사실은 인정되나" -/
  f3 : w.acquisition = some .privateSale
  /-- [s14] 원문: "원고들이 개발부담금의 부과개시시점 이전에 이번일로부터 이 사건 제1, 2토지를 합계 240,000,000원에 매수한 사실은 인정되나" -/
  f4 : w.contractBefore = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .enumerated
    priceShown := some true
    acquisition := some .privateSale
    contractBefore := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2010Du23774
