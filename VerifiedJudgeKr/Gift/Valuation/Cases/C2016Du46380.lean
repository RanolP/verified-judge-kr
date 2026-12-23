import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2019-07-11 선고 2016두46380 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2016두46380.md` (sha256 `839c00cb3353666a…`).
문장 대장: `docs/inh60/ledger/2016두46380.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2016Du46380

namespace I2

/-!
## 쟁점 2016두46380-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s24] 원문: "원심의 위와 같은 판단에 이 사건 주식 발행가액의 시가 여부나 주식가액의 평가방법에 대한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 시가를 산정하기 어려운 경우(HardToAssess w)라는 것을 끌어내려면 발행가액 말고 달리 시가로 볼 자료가 없다는 판단이 있어야 하는데, 판결문에는 발행가액 1주당 24,940원이 시가가 아니라는 판단(s23)만 있고 그 밖의 가액 자료가 없다는 구절이 없다. 보충적 평가방법을 법령대로 적용했다(w.suppApplied)는 판단도 따로 말한 구절이 없다. s23은 시행령 제54조 제4항(순자산가치만)에 의할 근거가 없다는 것까지만 말하고, '처분의 가액평가 방법은 적법하다'는 부분은 결론 자체여서 전제로 쓰지 않았다. 발행가액이 시가가 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항 제1호" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "2005. 12. 28. 증여분에 대한 증여세" -/
  f2 : w.cause = .gift
  /-- [s12] 원문: "2005. 12. 28. 증여분에 대한 증여세" -/
  f3 : w.baseDate = 20051228
  /-- [s23] 원문: "구 상증세법 시행령 제54조 제1항에 따라 순손익가치와 순자산가치에 의하여 이 사건 주식의 1주당 가액을 평가한 이 사건 처분" -/
  f4 : w.method = .supplementary
  /-- [s10] 원문: "2005. 12. 28. 총 60,000주를 주주배정 방식으로 유상증자(이하 ‘이 사건 유상증자’라 한다)를 할 때, 원고는 그 지분비율인 30%에 상당하는 18,000주(이하 ‘이 사건 주식’이라 한다)를 주당 24,940원에 자신의 명의로 배정받았다" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.own = true ∧ e.amount = 24940 ∧ e.date = some 20051228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "이 사건 주식의 발행가액인 1주당 24,940원은 평가기준일 당시 이 사건 주식의 객관적인 교환가치를 적정하게 반영하고 있었다고 볼 만한 사정이 없으므로 이를 시가로 볼 수 없고" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 24940 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.amount = 24940 → ¬ MarketValue w e := by
  exact fun e he h => not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20051228
    method := .supplementary
    evidence := [{ kind := .sale, amount := 24940, date := some 20051228, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2016Du46380
