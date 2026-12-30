import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2019-09-26 선고 2017두48406 (설치비지원결정취소처분등취소청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2019-09-26_2017두48406.md` (sha256 `b9e70ba4c92bb395…`).
원심: 부산고등법원 2017-05-10 선고 2016누22520, precedent-kr `일반행정/하급심/부산고등법원_2017-05-10_2016누22520.md` (sha256 `cb3bbc1b8aae8782…`).
제1심: 울산지방법원 2016-04-21 선고 2015구합6150, precedent-kr `일반행정/하급심/울산지방법원_2016-04-21_2015구합6150.md` (sha256 `0b08d8babddec148…`).
문장 대장: `docs/empins70/ledger/2017두48406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2017Du48406

namespace I1

/-!
## 쟁점 2017두48406-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s22] 원문: "관계 법령의 해석과 기속행위에 관한 법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (vocab_gap): 순환: 원고가 지원받을 자격이 없는 사업주인지를 다투는데(상고이유 제1점·제3점), 피보험자인 근로자가 없는 사업주의 자격은 정해진 유형에 없어 eligible 평가로만 정해진다. 자격이 없다는 구절(s34)은 그 다툼에 대한 법원의 결론이라 전제로 받지 않았다. 기속행위라는 점과 거짓 서류를 낸 점, 자격이 없으면 부정수급이라는 조건부 명제만 증명했다. 반환 상한도 유형 밖(other)에서는 정당하게 받을 금액이 있어야 정해지는데 판결에 그 금액이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "시설설치비 지원금을 받아 원고 명의의 직장어린이집 시설 취득에 사용한 것" -/
  f1 : w.program = .subsidy
  /-- [s21] 원문: "이 사건 지원금 반환처분" -/
  f2 : w.measure = .refundFraud
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b11] 원문: "대표사업장인 원고에게 시설설치비 지원금으로 2012. 11. 30.과 2013. 4. 10. 합계 380,610,000원(이하 ‘이 사건 지원금’이라고 한다)을 지급하였다"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f3 : w.recipient = some .self
  /-- [s34] 원문: "‘미취학 자녀가 있는 근로자 현황표’에 기재된 사람들은 모두 원고에게 속한 근로자가 아니었거나 고용보험의 피보험자격이 없는 사람들" -/
  f4 : w.act = some .falseEntry
  /-- [s34] 원문: "‘미취학 자녀가 있는 근로자 현황표’에 기재된 사람들은 모두 원고에게 속한 근로자가 아니었거나 고용보험의 피보험자격이 없는 사람들" -/
  f5 : w.reqFact = some .other
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b11] 원문: "2012. 11. 30.과 2013. 4. 10. 합계 380,610,000원"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f6 : w.receivedFrom = some 20121130 ∧ w.receivedTo = some 20130410 ∧ w.grossPaid = some 380610000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ Deceptive w ∧ (¬ w.eligible → Fraud w) := by
  refine ⟨(by simp only [Mandatory, hf.f2]; exact Or.inl hf.f1), Or.inl hf.f4, ?_⟩
  intro h
  exact ⟨by simp [Addressee, hf.f3], by simpa [Unqualified, hf.f5] using h, Or.inl hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    act := some .falseEntry
    reqFact := some .other
    receivedFrom := some 20121130
    receivedTo := some 20130410
    grossPaid := some 380610000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두48406-2 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s30] 원문: "재량권 일탈·남용이나 비례원칙에 관한 법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (vocab_gap): 순환: 원고가 지원받을 자격이 없는 사업주인지를 다투는데(상고이유 제1점·제3점), 피보험자인 근로자가 없는 사업주의 자격은 정해진 유형에 없어 eligible 평가로만 정해진다. 자격이 없다는 구절(s34)은 그 다툼에 대한 법원의 결론이라 전제로 받지 않았다. 재량권을 남용하지 않았다는 판단(s29, s30)도 이 쟁점에서 다툰 점의 결론이라 받지 않았다. 추가징수율이 상한 안이라는 점과, 자격이 없으면 처분사유가 있다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "시설설치비 지원금을 받아 원고 명의의 직장어린이집 시설 취득에 사용한 것" -/
  f1 : w.program = .subsidy
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b14] 원문: "이 사건 지원금의 2배인 761,220,000원을 추가징수하는 처분"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f2 : w.measure = .levy
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b11] 원문: "대표사업장인 원고에게 시설설치비 지원금으로 2012. 11. 30.과 2013. 4. 10. 합계 380,610,000원(이하 ‘이 사건 지원금’이라고 한다)을 지급하였다"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f3 : w.recipient = some .self
  /-- [s34] 원문: "‘미취학 자녀가 있는 근로자 현황표’에 기재된 사람들은 모두 원고에게 속한 근로자가 아니었거나 고용보험의 피보험자격이 없는 사람들" -/
  f4 : w.act = some .falseEntry
  /-- [s34] 원문: "‘미취학 자녀가 있는 근로자 현황표’에 기재된 사람들은 모두 원고에게 속한 근로자가 아니었거나 고용보험의 피보험자격이 없는 사람들" -/
  f5 : w.reqFact = some .other
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b11] 원문: "2012. 11. 30.과 2013. 4. 10. 합계 380,610,000원"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f6 : w.receivedFrom = some 20121130 ∧ w.receivedTo = some 20130410 ∧ w.grossPaid = some 380610000
  /-- [제1심 울산지방법원 2016-04-21 선고 2015구합6150 · b14] 원문: "이 사건 지원금의 2배인 761,220,000원을 추가징수하는 처분"
  상급심에서 파기·배척되지 않음: 원심이 a11에서 제1심 이유를 그대로 인용하면서 이 부분을 고치지 않았다. 제1심이 다툼 없는 사실과 서증으로 인정했고(b15) 상고이유로 다투어지지 않았다. -/
  f7 : w.levyPct = some 200

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LevyWithin w ∧ Deceptive w ∧ (¬ w.eligible → Ground w) := by
  have hl : LevyWithin w := by
    refine ⟨200, hf.f7, Or.inl ⟨500, ?_, by decide⟩⟩
    simp only [LevyCap, hf.f1]
    exact Or.inl ⟨20121130, hf.f6.1, by decide, by simp⟩
  refine ⟨hl, Or.inl hf.f4, ?_⟩
  intro h
  simp only [Ground, hf.f2]
  exact ⟨⟨by simp [Addressee, hf.f3], by simpa [Unqualified, hf.f5] using h, Or.inl hf.f4⟩, hl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .levy
    levyPct := some 200
    recipient := some .self
    act := some .falseEntry
    reqFact := some .other
    receivedFrom := some 20121130
    receivedTo := some 20130410
    grossPaid := some 380610000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2017Du48406
