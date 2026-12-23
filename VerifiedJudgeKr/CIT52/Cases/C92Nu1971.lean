import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1992-10-27 선고 92누1971 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-27_92누1971.md` (sha256 `edfc9710db1acbef…`).
문장 대장: `docs/cit52/ledger/92누1971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C92Nu1971

namespace I1

/-!
## 쟁점 92누1971-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 저가양도(유형 해당)는 인정사실에서 끌어냈다. 그러나 (1) 경제적 합리성이 없다는 판단을 결론('조세의 부담을 부당히 감소시킨 것으로 인정되는 경우에 해당')과 따로 말하는 구절이 없고, (2) 주주 소외 1의 지분율과 원고가 상장법인인지를 말하는 구절이 없어 소액주주가 아니라는 것(NotSmall)을 끌어낼 수 없다. '출자자 등에게'는 결론 문장의 일부라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고와 원고 법인의 주주인 소외 1과 사이에 1988.6.14. 양도된 대전투자금융주식회사 발행주식" -/
  f3 : w.form = .transfer
  /-- [s8] 원문: "1988.6.14. 양도된" -/
  f4 : w.actDate = 19880614
  /-- [s8] 원문: "소외 충남방적주식회사가 6.28. 특수관계 없는 소외 2로부터 일반적이고 정상적인 방법에 의하여 매수한 가격인 1주당 금 15,000원 정도" -/
  f5 : ({ amount := 15000 } : Comparable) ∈ w.comparables
  /-- [s8] 원문: "1주당 금 4,985원씩에 거래된 이 사건 주식의 양도" -/
  f6 : w.price = 4985
  /-- [s8] 원문: "원고 법인의 주주인 소외 1" -/
  f7 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "일반적이고 정상적인 방법에 의하여 매수한 가격" -/
  a1 : w.comparableFit { amount := 15000 }

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w := by
  simp only [TypeMet, hf.f3]
  refine ⟨15000, .comparable { amount := 15000 } ⟨hf.f5, rfl, ha.a1⟩, by simp [hf.f6], ?_⟩
  simp [GapOk, ThresholdOff, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    actDate := 19880614
    price := 4985
    comparables := [{ amount := 15000 }]
    comparableFit := fun _ => True
    tiesFromTaxpayer := [.shareholder {}] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by simp [model, World.base], rfl, ⟨{}, by simp [model, World.base]⟩⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C92Nu1971
