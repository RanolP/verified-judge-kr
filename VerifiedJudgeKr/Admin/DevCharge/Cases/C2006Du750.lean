import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2008-04-11 선고 2006두750 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-04-11_2006두750.md` (sha256 `f76f2e5ecc3a21c1…`).
문장 대장: `docs/devcharge5/ledger/2006두750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2006Du750

namespace I1

/-!
## 쟁점 2006두750-1 — 검증용(사후 검증)

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다
[s15] 원문: "실제 매입가액이 아닌 개별공시지가를 기준으로 개시시점지가를 산정하여 원고에게 개발부담금을 부과한 이 사건 처분은 위법하다고 하여 이를 취소한 것은 정당하고"

**미증명** (no_facts): 규칙(제5호)은 정상적인 거래가격일 것(normalPrice)과 사인에게서 샀을 것(acquisition)을 요구하는데, 판결문은 이 사건 매입가격이 정상적인 거래가격인지, 누구에게서 샀는지를 말하지 않고 시행령 제9조 제5항 제1호에 해당한다는 것만으로 결론을 냈다. 매입 시기와 과세표준 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "개발이익환수에 관한 법률 제10조 제3항 제5호" -/
  f1 : w.priceRegime = some .enumerated
  /-- [s13] 원문: "원고가 부과개시시점 이전에 이 사건 토지들을 매입하는 매매계약을 체결하고" -/
  f2 : w.contractBefore = some true
  /-- [s13] 원문: "부과개시시점 이후 그 계약에서 정한 바에 따라 중도금 및 잔금을 지급하였으며" -/
  f3 : w.paidAsAgreed = some true
  /-- [s13] 원문: "그 매매대금이 취득세의 과세표준이 된" -/
  f4 : w.taxBase = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BoughtBefore w ∧ w.taxBase = some true := by
  exact ⟨Or.inr ⟨hf.f2, hf.f3⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .enumerated
    contractBefore := some true
    paidAsAgreed := some true
    taxBase := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2006Du750
