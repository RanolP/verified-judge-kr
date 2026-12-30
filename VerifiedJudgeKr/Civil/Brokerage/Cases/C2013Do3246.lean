import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-06-27 선고 2013도3246 (부동산등기특별조치법 위반·공정증서원본불실기재·불실기재공정증서원본행사·공인중개사의 업무 및 부동산거래신고에 관한 법률 위반·부동산실권리자명의 등기에 관한 법률 위반)

원문: precedent-kr `형사/대법원/대법원_2013-06-27_2013도3246.md` (sha256 `3947152d12f3e513…`).
문장 대장: `docs/broker33/ledger/2013도3246.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2013Do3246

namespace I1

/-!
## 쟁점 2013도3246-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s19] 원문: "공인중개사법 제48조 제1호 및 제3호에서 정한 처벌 대상에 해당하지 아니하며, 또한 이를 위 규정들의 적용 대상인 중개행위에 대한 공동정범으로 처벌할 수도 없다"

**미증명** (rule_gap): 공소사실은 무등록 중개업자와의 공동정범이다. 규칙은 의뢰인 자신의 행위가 중개행위가 아니라는 데까지만 말하고, 중개의뢰인을 중개업자의 공동정범으로도 처벌할 수 없다는 법리(2011도6287, 이 판결)는 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f1 : w.dealRole = some .principal
  /-- [s20] 원문: "무등록 중개사업 영위" -/
  f2 : w.charge = some .unregistered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ BrokerageAct w ∧ ¬ Violation w := by
  refine ⟨not_brokerageAct_of_principal w hf.f1, ?_⟩
  intro v
  simp only [Violation, hf.f2] at v
  exact not_brokerageAct_of_principal w hf.f1 v.2.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    charge := some .unregistered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013도3246-2 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s19] 원문: "공인중개사법 제48조 제1호 및 제3호에서 정한 처벌 대상에 해당하지 아니하며, 또한 이를 위 규정들의 적용 대상인 중개행위에 대한 공동정범으로 처벌할 수도 없다"

**미증명** (rule_gap): 미등기 부동산의 전매를 중개하는 등 투기를 조장하는 행위(제33조 제7호)가 규칙의 죄 목록에 없고, 중개의뢰인을 공동정범으로 처벌할 수 없다는 법리도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f1 : w.dealRole = some .principal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ BrokerageAct w ∧ w.dealRole = some .principal := by
  exact ⟨not_brokerageAct_of_principal w hf.f1, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2013Do3246
