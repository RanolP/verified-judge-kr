import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2007-01-11 선고 2006다64245 (임금등)

원문: precedent-kr `민사/대법원/대법원_2007-01-11_2006다64245.md` (sha256 `8df4eb6fa0b2a1fe…`).
원심: 서울북부지방법원 2006-09-06 선고 2006나34, precedent-kr `민사/하급심/서울북부지방법원_2006-09-06_2006나34.md` (sha256 `5805b79ed873f47a…`).
제1심: 서울북부지방법원 2005-12-06 선고 2005가단28263, precedent-kr `민사/하급심/서울북부지방법원_2005-12-06_2005가단28263.md` (sha256 `10372cae4ba1a023…`).
문장 대장: `docs/minwage6/ledger/2006다64245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2006Da64245

namespace I1

/-!
## 쟁점 2006다64245-1 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s11] 원문: "‘비교대상 임금’에 산입된다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: tenure_counts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "근속기간에 따라 일률적으로 정해진 금액을 매월 정기적으로 지급받되, 결근할 경우 결근일수만큼 일할 계산된 금액을 공제한 금액을 지급받아 왔다" -/
  f1 : w.item = some ⟨.tenure, some true, none⟩
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "위 학원에서 도로주행강사로 근무하다가 퇴직하였다"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f2 : w.taxi = some false
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "원고 10은 2004. 7. 1.부터 2005. 5. 20.까지"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f3 : w.workTo = some 20050520

theorem holding (w : World) (hf : Findings w) : ItemCounts w := by
  exact ⟨_, hf.f1, Or.inr (Or.inl ⟨Or.inl hf.f2, .old, Or.inl ⟨_, hf.f3, by decide⟩, rfl⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.tenure, some true, none⟩
    taxi := some false
    workTo := some 20050520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다64245-2 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s12] 원문: "비교대상 임금을 산정함에 있어 주휴수당을 가산하여야 하며"

이 판결이 스스로 세운 법리로 증명함: weekly_holiday_counts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b33] 원문: "주휴수당(일주일 근무를 정상적으로 마친 근로자에게 일주일마다 주는 유급휴일에 대한 수당)"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f1 : ∃ m p, w.item = some ⟨.weeklyHoliday, m, p⟩
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "위 학원에서 도로주행강사로 근무하다가 퇴직하였다"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f2 : w.taxi = some false
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "원고 10은 2004. 7. 1.부터 2005. 5. 20.까지"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f3 : w.workTo = some 20050520
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b17] 원문: "시급제 계산방식의 임금은 전월 20일(21일의 오기임이 명백하다) 기산하여 금월 20일에 마감하고 금월 25일에 지급한다"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f4 : ∀ p, w.item = some p → p.monthly = some true

theorem holding (w : World) (hf : Findings w) : ItemCounts w := by
  obtain ⟨m, p, h⟩ := hf.f1
  have hm : m = some true := hf.f4 _ h
  subst hm
  exact ⟨_, h, Or.inr (Or.inl ⟨Or.inl hf.f2, .old, Or.inl ⟨_, hf.f3, by decide⟩, rfl⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.weeklyHoliday, some true, none⟩
    taxi := some false
    workTo := some 20050520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006다64245-3 — 보정용

법원의 결론: 차액 청구를 막는 약정으로서 효력이 없다
[s14] 원문: "그와 같은 임금약정은 위와 같은 최저임금법 규정에 반하는 것으로 무효라 할 것이다"

**미증명** (no_facts): 보전 약정이 있었다는 것은 피고의 주장일 뿐이고 제1심(b53)은 그런 합의를 인정할 증거가 없다고 했다. 이 법원은 "약정이 있었다 하더라도" 무효라고 가정하여 판단했으므로 w.waiver = some .coverByExcluded를 인정사실로 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "위 학원에서 도로주행강사로 근무하다가 퇴직하였다"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f1 : w.taxi = some false
  /-- [제1심 서울북부지방법원 2005-12-06 선고 2005가단28263 · b12] 원문: "원고 10은 2004. 7. 1.부터 2005. 5. 20.까지"
  상급심에서 파기·배척되지 않음: 이 법원이 '원심이 인용한 제1심판결이 인정한 사실관계'에 따라 판단했다. 직종과 근무 기간은 상고이유에서 다투어지지 않았고 파기 이유도 아니다(파기 이유는 근속수당의 산입 여부). -/
  f2 : w.workTo = some 20050520

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    workTo := some 20050520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2006Da64245
