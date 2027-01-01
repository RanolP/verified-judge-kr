import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-10-08 선고 2021다304779 (임금·사납금청구[택시운전근로자들이 만근일을 초과하여 근무한 날의 근로시간에 대해서도 최저임금이 지급되어야 하는지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-10-08_2021다304779_304786.md` (sha256 `4b983f569a1c3b4c…`).
원심: 수원지방법원 2021-11-26 선고 2021나53535(본소), 2021나53542(반소), precedent-kr `민사/하급심/수원지방법원_2021-11-26_2021나53535_본소_2021나53542_반소.md` (sha256 `bc15c8ea58db4c6e…`).
제1심: 수원지방법원 2021-01-14 선고 2019가단545405(본소), 2020가단530294(반소), precedent-kr `민사/하급심/수원지방법원_2021-01-14_2019가단545405_본소_2020가단530294_반소.md` (sha256 `b6954b48f518ca27…`).
문장 대장: `docs/minwage6/ledger/2021다304779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2021Da304779

namespace I1

/-!
## 쟁점 2021다304779-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s8] 원문: "소정근로시간 단축 합의는 강행법규인 최저임금법 제6조 제5항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효이고"

**미증명** (other): 순환: 소정근로시간 단축 합의가 최저임금법 특례조항의 적용을 잠탈·회피하기 위한 탈법행위인지가 바로 다툰 점이다. 규칙이 요구하는 회피 목적(evadePurpose)과 불일치(mismatch)는 그 쟁점의 평가이고, 판결문은 원심의 "판시와 같은 이유"를 옮기지 않아 정액사납금제·실제 근무형태의 변경 여부를 말하는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고와 근로계약을 체결하고 1일 2교대제 택시운전근로자로 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s15] 원문: "△△시에서 일반택시운송사업을 영위하는 회사이고" -/
  f2 : w.region = some .city
  /-- [s8] 원문: "2010년 임금협정 이후에 체결된 각 변경 임금협정에 의한 소정근로시간 단축 합의" -/
  f3 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다304779-2 — 검증용(사후 검증)

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s8] 원문: "종전 단체협약인 2010년 임금협정에서 정한 소정근로시간을 기준으로 최저임금 미달액을 산정하여야 한다"

**미증명** (other): 순환: 목표 HoursConfirmed는 ClauseVoid w를 그대로 품고 있는데, 소정근로시간 단축 합의의 효력은 같은 상고이유(s8, s9)에서 다툰 핵심이고 쟁점 1에서도 증명되지 않았다. 그것을 전제로 받으면 목표의 절반이 전제 자체다. 종전 협정의 시간이 법원이 적용한 시간과 같다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 수원지방법원 2021-01-14 선고 2019가단545405(본소), 2020가단530294(반소) · b43] 원문: "근로시간은 6시간 40분 근로하여 잔여시간은 휴게시간으로 한다"
  상급심이 수긍함: [s9] "원심판결 이유를 관련 법리와 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당하고" -/
  f1 : w.priorDayMin = some 400
  /-- [제1심 수원지방법원 2021-01-14 선고 2019가단545405(본소), 2020가단530294(반소) · b89] 원문: "1일 소정근로시간 6시간 40분"
  상급심이 수긍함: [s9] "원심판결 이유를 관련 법리와 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당하고" -/
  f2 : w.assertedDayMin = some 400

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "탈법행위에 해당하여 무효이고" -/
  a1 : ClauseVoid w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ m, fallbackDayMin w = some m ∧ w.assertedDayMin = some m := by
  exact ⟨400, by rw [fallbackDayMin, hf.f1]; rfl, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 400
    assertedDayMin := some 400
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨Or.inl trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다304779-3 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s21] 원문: "원고들이 만근일을 초과하여 근로한 날의 근로시간은 최저임금 지급 대상 시간에 포함되지 않는다고 볼 여지가 크다"

이 판결이 스스로 세운 법리로 증명함: extra_day_not, full_days
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "월 소정의 근로일수에 관하여 교대제의 만근일수를 25일로 정하면서(제6조) 이를 초과한 경우" -/
  f1 : w.hourKind = some .extraDay
  /-- [s17] 원문: "운전기사의 월 근로일수를 25일 만근(2월은 23일 또는 24일 만근)으로 정하면서" -/
  f2 : w.hourKind = some .extraDay

theorem holding (w : World) (hf : Findings w) : ¬ w.special → HourNotPayable w := by
  exact fun hs => Or.inl ⟨Or.inr (Or.inr hf.f1), hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .extraDay }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021다304779-4 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s26] 원문: "피고의 신의칙 위반 항변과 원고들에게 추가 사납금 등을 납부할 의무가 있음을 전제로 하는 피고의 예비적 반소청구를 모두 배척하였다"

**미증명** (other): 순환: 신의칙 항변의 당부가 바로 다툰 점이다. 판결문은 "그 판시와 같은 이유로" 배척한 원심을 수긍했을 뿐 근거 사실을 적지 않았고, 규칙에도 신의칙의 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고와 근로계약을 체결하고 1일 2교대제 택시운전근로자로 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2021Da304779
