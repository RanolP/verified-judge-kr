import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1993-05-25 선고 93도773 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1993-05-25_93도773.md` (sha256 `1a669cd806302791…`).
문장 대장: `docs/broker33/ledger/93도773.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C93Do773

namespace I1

/-!
## 쟁점 93도773-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s12] 원문: "부동산중개업법 제15조 제4호 소정의 부동산 임대, 분양 등과 관련이 있는 증서라고 볼 수 없다"

**미증명** (vocab_gap): 순환: 분양계약서가 금지된 증서인지가 쟁점이고 규칙은 그 평가(paperBanned)를 그대로 요구한다. 개별 상가의 매매계약서일 뿐이라는 사실(s11)을 옮길 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부동산중개업법 제15조 제4호 소정의" -/
  f1 : w.charge = some .bannedPaper

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.paperBanned → ¬ Violation w := by
  intro h v
  simp only [Violation, hf.f1] at v
  have p := v.2.2
  split at p <;> first | exact p | exact h p

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .bannedPaper }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93도773-2 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s15] 원문: "이를 들어 피고인이 부동산투기를 조장한 것이라고 할 수 없고"

**미증명** (rule_gap): 부동산투기를 조장하는 행위의 금지는 규칙의 죄·금지행위(Charge) 목록에 없다. 직접 당사자가 된 거래여서 중개행위가 아니라는 점만 끌어낼 수 있다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "판시 상가의 전매는 피고인이 중개인으로서가 아니라 매도인으로서 한 것이고" -/
  f1 : w.dealRole = some .principal
  /-- [s15] 원문: "피고인은 부동산중개업자이기는 하지만" -/
  f2 : w.isBrokerEtc = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ BrokerageAct w ∧ w.dealRole = some .principal := by
  exact ⟨not_brokerageAct_of_principal w hf.f1, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    isBrokerEtc := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C93Do773
