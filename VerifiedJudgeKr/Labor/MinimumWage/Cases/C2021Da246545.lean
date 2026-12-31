import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-07-25 선고 2021다246545 (임금[주휴수당이 최저임금 지급대상인지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-25_2021다246545.md` (sha256 `ce61b98b450993ee…`).
원심: 대전지방법원 2021-05-26 선고 2020나103656, precedent-kr `민사/하급심/대전지방법원_2021-05-26_2020나103656.md` (sha256 `1a562dff0a07089e…`).
제1심: 대전지방법원 천안지원 2020-01-22 선고 2017가단105902, precedent-kr `민사/하급심/대전지방법원 천안지원_2020-01-22_2017가단105902.md` (sha256 `e449cb477e72957c…`).
문장 대장: `docs/minwage6/ledger/2021다246545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2021Da246545

namespace I1

/-!
## 쟁점 2021다246545-1 — 보정용

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s13] 원문: "모든 원고들에 대하여 소정근로시간 단축의 효력이 없고"

**미증명** (other): 순환: 이 쟁점에서 다툰 것이 바로 합의가 탈법행위로 무효인지이고, 회피 목적·실제 근로시간과의 불일치·실제 변경 없음은 그 결론을 이루는 평가다. 판결문에는 그 판단 말고 따로 끌어낼 인정사실이 없어 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "운송수입금 중 일부만 사납금으로 납부하고 나머지 운송수입금(이하 ‘초과운송수입금’이라 한다)은 원고들이 수령하며" -/
  f1 : w.fixedQuota = some true
  /-- [s12] 원문: "피고와 노동조합이 2008년 임금협정을 한 이후 각종 형태로 소정근로시간을 단축한 것" -/
  f2 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다246545-2 — 보정용

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이다
[s19] 원문: "원심의 판단은 정당하고 거기에 상고이유 주장과 같은 최저임금 지급대상 시간에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: holiday_payable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "주휴시간" -/
  f1 : w.hourKind = some .weeklyHoliday

theorem holding (w : World) (hf : Findings w) : HourPayable w := by
  exact Or.inr (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .weeklyHoliday }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다246545-3 — 보정용

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s18] 원문: "피고가 원고들에게 최저임금에 해당하는 주휴수당을 지급할 의무가 있다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "나머지 운송수입금(이하 ‘초과운송수입금’이라 한다)은 원고들이 수령하며 피고로부터 별도의 급여를 받지 않는 내용의 이른바 ‘도급제’ 방식으로 임금을 지급받았다고 인정하였다" -/
  f1 : w.onlyOutput = some true
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b10] 원문: "택시운전근로자들이다"
  상급심에서 파기·배척되지 않음: 제1심이 인정사실로 적었고 원심이 민사소송법 제420조로 인용한 부분이다(a14, 고쳐 쓰거나 삭제한 줄이 아니다). 상고이유는 임금 지급 방식·단축의 효력·주휴시간·상계를 다투었을 뿐 이 사실은 다투지 않았다. -/
  f2 : w.taxi = some true
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b10] 원문: "피고는 아산시에서 택시운송사업을 영위하는 회사이고"
  상급심에서 파기·배척되지 않음: 제1심이 인정사실로 적었고 원심이 민사소송법 제420조로 인용한 부분이다(a14, 고쳐 쓰거나 삭제한 줄이 아니다). 상고이유는 임금 지급 방식·단축의 효력·주휴시간·상계를 다투었을 뿐 이 사실은 다투지 않았다. -/
  f3 : w.region = some .city
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b14] 원문: "2014. 4. ~ 2015. 3."
  상급심에서 파기·배척되지 않음: 제1심이 인정사실로 적었고 원심이 민사소송법 제420조로 인용한 부분이다(a14, 고쳐 쓰거나 삭제한 줄이 아니다). 상고이유는 임금 지급 방식·단축의 효력·주휴시간·상계를 다투었을 뿐 이 사실은 다투지 않았다. -/
  f4 : w.workFrom = some 20140401

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b10] 원문: "피고에게 고용되어 재직하고 있거나 퇴직한 택시운전근로자들이다"
  상급심에서 파기·배척되지 않음: 제1심이 인정사실로 적었고 원심이 민사소송법 제420조로 인용한 부분이다(a14, 고쳐 쓰거나 삭제한 줄이 아니다). 상고이유는 임금 지급 방식·단축의 효력·주휴시간·상계를 다투었을 뿐 이 사실은 다투지 않았다. -/
  a1 : w.worker

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OwesGap w := by
  exact ⟨ha.a1, Or.inl (Or.inr ⟨hf.f1, hf.f2, _, _, hf.f3, hf.f4, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyOutput := some true
    taxi := some true
    region := some .city
    workFrom := some 20140401
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021다246545-4 — 보정용

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s13] 원문: "2008년 임금협정상 소정근로시간이 적용된다는 원심의 결론은 정당한 것으로 받아들일 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b16] 원문: "2008년 노동조합과 사이에 임금협정을 체결하여 소정근로시간을 1일 6시간으로 합의하였다(2008년 임금협정 제5조)"
  상급심이 수긍함: [s13] "2008년 임금협정상 소정근로시간이 적용된다는 원심의 결론은 정당한 것으로 받아들일 수 있고" -/
  f1 : w.priorDayMin = some 360
  /-- [제1심 대전지방법원 천안지원 2020-01-22 선고 2017가단105902 · b46] 원문: "2008년 임금협정 상의 소정근로시간인 1일 6시간을 곱하여"
  상급심이 수긍함: [s13] "2008년 임금협정상 소정근로시간이 적용된다는 원심의 결론은 정당한 것으로 받아들일 수 있고" -/
  f2 : w.assertedDayMin = some 360

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "모든 원고들에 대하여 소정근로시간 단축의 효력이 없고" -/
  a1 : ClauseVoid w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HoursConfirmed w := by
  exact ⟨ha.a1, Or.inl ⟨360, by rw [fallbackDayMin, hf.f1]; rfl, hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 360
    assertedDayMin := some 360
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨Or.inl trivial⟩⟩

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2021Da246545
