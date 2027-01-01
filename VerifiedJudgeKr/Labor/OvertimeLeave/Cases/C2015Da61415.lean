import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-06-25 선고 2015다61415 (임금등)

원문: precedent-kr `민사/대법원/대법원_2020-06-25_2015다61415.md` (sha256 `1972d262167e761f…`).
원심: 서울고등법원 2015-08-28 선고 2014나32153, precedent-kr `민사/하급심/서울고등법원_2015-08-28_2014나32153.md` (sha256 `d605f6dc0de5f83d…`).
제1심: 서울중앙지방법원 2014-05-29 선고 2012가합33469, precedent-kr `민사/하급심/서울중앙지방법원_2014-05-29_2012가합33469.md` (sha256 `b49ece5a81edc108…`).
문장 대장: `docs/overt56/ledger/2015다61415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2015Da61415

namespace I1

/-!
## 쟁점 2015다61415-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s20] 원문: "이 사건 캐빈어학수당은 통상임금에 해당한다"

**미증명** (other): 순환: 다툼은 어학자격 등급이 소정근로의 가치 평가와 관련된 기준인지(basisTiedToWork)와 소정근로의 대가인지(forWork)이고, 이를 말하는 구절(s22~s24)은 그 다툼에 대한 법원의 평가다. 고정성을 따로 판단한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "캐빈어학수당 명목으로 매월 지급하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s21] 원문: "어학자격을 1급에서 5급까지 부여한 후 1급 소지자에게 30,000원, 2급 소지자에게 20,000원, 3급 소지자에게 10,000원을" -/
  f2 : w.recipients = some .byOther

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .byOther }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다61415-2 — 검증용(사후 검증)

법원의 결론: 월의 통상임금 산정 기준시간 수를 정했다
[s29] 원문: "통상임금 산정 기준시간이 월 226시간이라고 판단하였다"

**미증명** (no_facts): 1주의 소정근로시간과 일요일의 유급 시간을 말하는 구절이 없다. 토요일 4시간을 유급휴일로 간주했다는 구절(s29)만 있어 1주의 합계 시간(weeklyPaidHours)을 정할 수 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2015다61415-3 — 검증용(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s33] 원문: "피고는 원고들에게 휴일근로수당을 지급할 의무가 없다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울중앙지방법원 2014-05-29 선고 2012가합33469 · b36] 원문: "주휴일 등의 휴일에 근로하도록 한 경우"
  상급심이 수긍함: [s34] "원심의 위와 같은 판단에 상고이유 주장과 같이 휴일대체에 관한 법리를 오해하는 등의 잘못이 없다" -/
  f1 : w.dayKind = some .legalHoliday
  /-- [제1심 서울중앙지방법원 2014-05-29 선고 2012가합33469 · b69] 원문: "근로자들의 동의를 얻은 사실을 인정할 수 있다"
  상급심이 수긍함: [s34] "원심의 위와 같은 판단에 상고이유 주장과 같이 휴일대체에 관한 법리를 오해하는 등의 잘못이 없다" -/
  f2 : w.substituteBasis = some true
  /-- [제1심 서울중앙지방법원 2014-05-29 선고 2012가합33469 · b69] 원문: "교체할 휴일을 미리 특정하여 고지하였으며"
  상급심이 수긍함: [s34] "원심의 위와 같은 판단에 상고이유 주장과 같이 휴일대체에 관한 법리를 오해하는 등의 잘못이 없다" -/
  f3 : w.substituteNotice = some true

theorem holding (w : World) (hf : Findings w) : w.substituteSpecial ≠ some true → NotHolidayWork w := by
  intro h
  exact Or.inr (Or.inr ⟨Or.inl ⟨Or.inl hf.f1, hf.f2⟩, hf.f3, h⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayKind := some .legalHoliday
    substituteBasis := some true
    substituteNotice := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2015Da61415
