import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2014-10-27 선고 2014다212926 (공제금지급청구)

원문: precedent-kr `민사/대법원/대법원_2014-10-27_2014다212926.md` (sha256 `68ea8f2e863ded49…`).
문장 대장: `docs/broker33/ledger/2014다212926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2014Da212926

namespace I1

/-!
## 쟁점 2014다212926-1 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s8] 원문: "중개행위에 포함된다고 판단한 것은 정당하고"

**미증명** (no_facts): 목적물이 "이 사건 부동산"으로만 적혀 있어 토지인지 건축물인지 알 수 없고, 중개대상물이라는 별도의 판단 구절도 없다. 사회통념상 중개행위라는 판단은 쟁점의 결론이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "스타부동산중개컨설팅의 중개로 소외 1, 2에게 이 사건 부동산을" -/
  f1 : w.dealRole = some .intermediary
  /-- [s15] 원문: "매도하기로 하는 이 사건 매매계약을 체결하면서" -/
  f2 : w.stage = some .forming
  /-- [s15] 원문: "원고는 2010. 9. 13." -/
  f3 : w.actDate = some 20100913
  /-- [s15] 원문: "이 사건 부동산을 285,000,000원에 매도하기로 하는" -/
  f4 : w.salePrice = some 285000000
  /-- [s15] 원문: "소외 1, 2에게 이 사건 부동산을 285,000,000원에 매도하기로 하는" -/
  f5 : w.clientSide = some .transferor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w → BrokerageAct w := by
  intro h
  exact brokerageAct_of_forming w h hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    stage := some .forming
    actDate := some 20100913
    salePrice := some 285000000
    clientSide := some .transferor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다212926-2 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 없다
[s19] 원문: "피고는 원고에 대하여 공제금지급의무를 부담하지 아니한다고 볼 여지가 많다"

**미증명** (vocab_gap): 순환: 공제계약 당시 사고 발생이 이미 확정되어 있었는지(accidentSettled)가 바로 쟁점이다. 손해 발생(2010. 9. 14.)이 공제계약(2010. 10. 15.)보다 앞선다는 사실은 있으나 공제계약일 필드와 두 날짜에서 확정 여부를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 2010. 9. 13." -/
  f1 : w.actDate = some 20100913
  /-- [s15] 원문: "스타부동산중개컨설팅의 중개로 소외 1, 2에게 이 사건 부동산을" -/
  f2 : w.dealRole = some .intermediary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20100913
    dealRole := some .intermediary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2014Da212926
