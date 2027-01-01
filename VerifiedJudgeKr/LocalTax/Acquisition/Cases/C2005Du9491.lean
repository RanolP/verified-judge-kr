import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2007-04-12 선고 2005두9491 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-12_2005두9491.md` (sha256 `849c75981cd1e469…`).
원심: 서울고등법원 2005-07-12 선고 2004누13631, precedent-kr `세무/하급심/서울고등법원_2005-07-12_2004누13631.md` (sha256 `0b8e139c44614ede…`).
제1심: 서울행정법원 2004-06-11 선고 2003구합11599, precedent-kr `세무/하급심/서울행정법원_2004-06-11_2003구합11599.md` (sha256 `afaa56d0ba49825a…`).
문장 대장: `docs/acq7/ledger/2005두9491.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2005Du9491

namespace I1

/-!
## 쟁점 2005두9491-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "원고에게 위 부동산에 관한 취득세 납부의무가 있다고 본 원심의 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제1심 판시 과세대상 부동산" -/
  f1 : w.subject = .property
  /-- [제1심 서울행정법원 2004-06-11 선고 2003구합11599 · b24] 원문: "원고 명의로 상속을 원인으로 한 소유권이전등기가 마쳐졌다"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실과 증거로 인정한 것을 원심이 그대로 인용했고(a15), 대법원도 제1심판결 이유의 사실을 전제로 판단했다(s9). 상고이유는 한정승인 상속이 과세대상인지의 법리뿐이다(s10). -/
  f2 : w.cause = .inheritance
  /-- [제1심 서울행정법원 2004-06-11 선고 2003구합11599 · b24] 원문: "이 사건 각 부동산에 대하여는 2003. 1. 23. 원고 명의로 상속을 원인으로 한 소유권이전등기가 마쳐졌다"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실과 증거로 인정한 것을 원심이 그대로 인용했고(a15), 대법원도 제1심판결 이유의 사실을 전제로 판단했다(s9). 상고이유는 한정승인 상속이 과세대상인지의 법리뿐이다(s10). -/
  f3 : w.registeredOwn
  /-- [제1심 서울행정법원 2004-06-11 선고 2003구합11599 · b15] 원문: "소외 1이 2000. 5. 18. 사망하자"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실과 증거로 인정한 것을 원심이 그대로 인용했고(a15), 대법원도 제1심판결 이유의 사실을 전제로 판단했다(s9). 상고이유는 한정승인 상속이 과세대상인지의 법리뿐이다(s10). -/
  f4 : w.date = 20000518
  /-- [제1심 서울행정법원 2004-06-11 선고 2003구합11599 · b81] 원문: "성북동 대지 및 건물은 대지면적이 827㎡이고, 그 지상에 있는 건물의 시가표준액이 77,520,800원이며, 평창동 대지 및 건물은 대지면적이 794㎡이고, 그 지상에 있는 건물의 시가표준액이 47,814,210원인 사실"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실과 증거로 인정한 것을 원심이 그대로 인용했고(a15), 대법원도 제1심판결 이유의 사실을 전제로 판단했다(s9). 상고이유는 한정승인 상속이 과세대상인지의 법리뿐이다(s10). -/
  f5 : w.houses = [(827, 77520800), (794, 47814210)]
  /-- [제1심 서울행정법원 2004-06-11 선고 2003구합11599 · b13] 원문: "‘성북동 대지 및 건물’과 ‘평창동 대지 및 건물’"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실과 증거로 인정한 것을 원심이 그대로 인용했고(a15), 대법원도 제1심판결 이유의 사실을 전제로 판단했다(s9). 상고이유는 한정승인 상속이 과세대상인지의 법리뿐이다(s10). -/
  f6 : w.farmland = some false

theorem holding (w : World) (hf : Findings w) : ¬ Excepted w → Liable w := by
  intro he
  refine liable_of_acquired hf.f1 ?_ ?_ he
  · simp only [Acquired, hf.f2]
    exact Or.inl ⟨hf.f3, by rw [hf.f2]; intro h; cases h⟩
  · have hx : ¬ InheritExempt w := by
      rintro ⟨-, -, h | h⟩
      · exact h.2 ⟨by rw [hf.f4]; decide, by rw [hf.f4]; decide, by simp [hf.f5], by simp [hf.f5]⟩
      · exact h.2 hf.f6
    have hd : ¬ w.date < 19950101 := by rw [hf.f4]; decide
    simp [NonTaxed, hf.f2, hx, hd]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance
    date := 20000518
    registeredOwn := True
    houses := [(827, 77520800), (794, 47814210)]
    farmland := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2005Du9491
