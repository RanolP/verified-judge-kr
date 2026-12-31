import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2007-06-28 선고 2007두5103 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-06-28_2007두5103.md` (sha256 `0550524e31f2146d…`).
문장 대장: `docs/devcharge5/ledger/2007두5103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2007Du5103

namespace I1

/-!
## 쟁점 2007두5103-1 — 검증용(사후 검증)

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s10] 원문: "위 연체이자를 개발이익 산정시 공제되는 토지매입가액에 포함된다고 판단하였는바, 앞서 본 법리와 기록에 의하여 살펴보면, 이러한 원심의 사실인정과 판단은 옳은 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: all_paid_to_seller
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지에 관한 매매가격과 잔금지급의 지연으로 발생한 연체이자를 포함한 금액이 이 사건 토지 취득에 관련한 취득세 및 등록세의 과세표준이 되었을" -/
  f1 : w.taxBase = some true
  /-- [s10] 원문: "잔금지급의 지연으로 발생한 연체이자" -/
  f2 : w.priceItem = some .balanceLate

theorem holding (w : World) (hf : Findings w) : InPurchasePrice w := by
  exact Or.inr hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxBase := some true
    priceItem := some .balanceLate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2007Du5103
