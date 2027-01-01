import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2016-07-07 선고 2014두1956 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-07-07_2014두1956.md` (sha256 `1dbcc517134b1dcf…`).
문장 대장: `docs/vat6/ledger/2014두1956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2014Du1956

namespace I1

/-!
## 쟁점 2014두1956-1 — 검증용(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s16] 원문: "이를 비영업용으로 전용한 것으로 봄이 타당하고"

**미증명** (rule_gap): 다툼은 일시적 사용인지 비영업용 전용인지다. 법원은 '상당한 기간 사용해 가치가 상당히 하락'을 요건으로 했는데(s12) SelfSupply에는 그 구분이 없다. 사용 용도와 공제 사실만으로 SelfSupply를 보이면 다툼이 된 판단 없이 성립하므로 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "임직원의 출장이나 대리점 방문 등의 용도로 사용" -/
  f1 : w.use = some .nonBusinessCar
  /-- [s15] 원문: "매입세액을 공제받았다가" -/
  f2 : w.inputDeducted = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .nonBusinessCar
    inputDeducted := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두1956-2 — 검증용(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s16] 원문: "딜러에게 다시 양도한 거래는 별도의 부가가치세 과세대상 거래에 해당한다"

이 판결이 스스로 세운 법리로 증명함: supply_after_deemed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "국내 소매업자(이하 ‘딜러’라 한다)에게 판매하는 자동차판매업자인 사실" -/
  f1 : w.business = some .otherTaxable
  /-- [s15] 원문: "벤츠 차량’이라 한다)을 수입하여 원고와 대리점 계약을 체결한 국내 소매업자(이하 ‘딜러’라 한다)에게 판매하는 자동차판매업자" -/
  f2 : w.usedInBusiness = some true
  /-- [s15] 원문: "소형승용차" -/
  f3 : w.object = some .movable
  /-- [s15] 원문: "딜러에게 신차보다 할인하여 판매한" -/
  f4 : w.cause = some .sale
  /-- [s15] 원문: "이 사건 임직원용 차량을 그 수입일부터 일정한 기간이 지난 후에 임직원의 출장 등의 용도로 사용을 개시하고" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    usedInBusiness := some true
    object := some .movable
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2014두1956-4 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s27] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 다툼은 시승용 차량이 비영업용인지다. 판매 촉진을 위한 시승 제공이 '영업용'이라는 판단을 전제로 받으면 곧 결론이고, 영업용·비영업용을 가르는 원자 사실 규칙이 없다(Use에 시승이 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "소비자의 시승 등의 용도로 사용한 사실" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Supply.Cases.C2014Du1956
