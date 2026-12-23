import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-10-25 선고 2016두39573 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-10-25_2016두39573.md` (sha256 `434d77b316b76b31…`).
문장 대장: `docs/cit52/ledger/2016두39573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2016Du39573

namespace I1

/-!
## 쟁점 2016두39573-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s17] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 군인공제회가 주주라는 구절만 있고 지분율(소액주주가 아닌지)을 말하는 구절이 없어 특수관계를 끌어낼 수 없다. 유형 해당(고율 차용)과 경제적 합리성 결여는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "군인공제회로부터 이자율 연 13.06%로 금전을 차입한" -/
  f1 : w.form = .borrowing
  /-- [s11] 원문: "이자율 연 13.06%로" -/
  f2 : w.price = 1306
  /-- [s14] 원문: "2009년부터 2011년까지의 당좌대출이자율 연 8.5%" -/
  f3 : w.overdraftRate = 850
  /-- [s11] 원문: "1999. 12. 3.경 주주인 군인공제회로부터 이자율 연 13.06%로 금전을 차입한" -/
  f4 : w.loanDate = 19991203
  /-- [s11] 원문: "주주인 군인공제회로부터" -/
  f5 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 시가인 당좌대출이자율" -/
  a1 : MarketRate w w.overdraftRate
  /-- [s11] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 것이라고 할 수 있으므로" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f1]
  refine ⟨w.overdraftRate, .rate _ (Or.inr (Or.inl hf.f1)) ha.a1, by simp [hf.f2, hf.f3], ?_⟩
  unfold GapOk
  rw [hf.f2, hf.f3]
  right; right; right
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fyStart := 20090101
    form := .borrowing
    price := 1306
    overdraftRate := 850
    loanDate := 19991203
    tiesFromTaxpayer := [.shareholder {}] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨{}, by simp [model, World.base]⟩, rfl, rfl⟩, ⟨?_, by simp [model, World.base]⟩⟩
  exact .overdraft2009 (Or.inr (by simp [model, World.base])) ⟨by simp [decreeHas, model, World.base], by simp [model, World.base]⟩ (Or.inl rfl)

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2016Du39573
