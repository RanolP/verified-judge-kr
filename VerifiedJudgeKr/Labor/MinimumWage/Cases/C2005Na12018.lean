import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 부산고등법원 2006-07-12 선고 2005나12018 (임금)

원문: precedent-kr `민사/하급심/부산고등법원_2006-07-12_2005나12018.md` (sha256 `34637ba70f331242…`).
문장 대장: `docs/minwage6/ledger/2005나12018.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2005Na12018

namespace I1

/-!
## 쟁점 2005나12018-1 — hold-out(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s55] 원문: "소정의 근로자에 해당한다고 봄이 상당하다"

**미증명** (other): 순환: 다툰 점이 근로자인지 그 자체이고 규칙에서 w.worker는 평가적 원시 술어다. 이를 전제로 받으면 결론을 되풀이한다. 근로자성을 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "전자부품 제조 및 판매업을 영위하는 회사로서" -/
  f1 : w.taxi = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005나12018-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s61] 원문: "연장근로수당, 야간근로수당 및 특근수당은 최저임금의 적용을 위한 임금에 산입될 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "각자의 근무시간에 따라 [별표3] 기재와 같이 연장근로수당, 야간근로수당 및 특근수당을 지급받았다" -/
  f1 : w.item = some ⟨.overtime, none, none⟩
  /-- [s34] 원문: "전자부품 제조 및 판매업을 영위하는 회사로서 창원시 팔용동 43-3 소재 피고 회사의 공장에는 약 350명의 생산직 근로자들이 근무하고" -/
  f2 : w.taxi = some false
  /-- [s62] 원문: "원고들이 구하는 2003년 9월까지 피고 회사에서 근무한 일수" -/
  f3 : w.workTo = some 20030930

theorem holding (w : World) (hf : Findings w) : ItemExcluded w := by
  exact ⟨_, hf.f1, Or.inr (Or.inl ⟨Or.inl hf.f2, .old, Or.inl ⟨_, hf.f3, by decide⟩, rfl⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.overtime, none, none⟩
    taxi := some false
    workTo := some 20030930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005나12018-3 — hold-out(사후 검증)

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s58] 원문: "최저임금액과 실제로 지급받은 금액의 차액을 지급할 의무가 있다"

**미증명** (no_facts): 비교대상 임금이 피고 회사의 일급(8시간 8,250원)과 소외 회사의 월 59,220원으로 이루어지는데, 월급 부분을 시간급으로 바꿀 월 소정근로시간이나 근무일수가 [별표 2]에만 있고 판결문 자료에는 별표가 없다. 근무일수가 적은 달에는 충족할 수도 있다(법원도 원고 장봉의 2003년 8월분은 최저임금액을 초과했다고 했다). 일급만 임금으로 적으면 월급 부분을 빠뜨리게 되어 w.wage를 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "2003. 4. 1.부터 같은 해 7. 31.까지 1일 8,250원" -/
  f1 : w.workFrom = some 20030401
  /-- [s37] 원문: "2003. 4. 1.부터 같은 해 7. 31.까지 1일 8,250원" -/
  f2 : w.workTo = some 20030731
  /-- [s65] 원문: "2002. 9. 1.부터 2003. 8. 31.까지 2,275원(18,200원/8)" -/
  f3 : w.statedRate = some 2275
  /-- [s34] 원문: "전자부품 제조 및 판매업을 영위하는 회사로서" -/
  f4 : w.taxi = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s55] 원문: "소정의 근로자에 해당한다고 봄이 상당하다" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFrom := some 20030401
    workTo := some 20030731
    statedRate := some 2275
    taxi := some false
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2005Na12018
