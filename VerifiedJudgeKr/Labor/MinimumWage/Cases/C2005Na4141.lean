import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 서울서부지방법원 2006-08-24 선고 2005나4141 (임금)

원문: precedent-kr `민사/하급심/서울서부지방법원_2006-08-24_2005나4141.md` (sha256 `25241c892918c2de…`).
문장 대장: `docs/minwage6/ledger/2005나4141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2005Na4141

namespace I1

/-!
## 쟁점 2005나4141-1 — hold-out(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s53] 원문: "원고들은 근로기준법과 최저임금법의 적용을 받는 피고의 근로자라 할 것이다"

**미증명** (other): 순환: 다툰 점이 근로자인지 그 자체이고 규칙에서 w.worker는 평가적 원시 술어다. 이를 전제로 받으면 결론을 되풀이한다. 근로자성을 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2002. 4. 20.경까지 피고의 반월공장에서 근무하면서" -/
  f1 : w.workTo = some 20020420

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workTo := some 20020420 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005나4141-2 — hold-out(사후 검증)

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s57] 원문: "최저임금에서 실제로 지급받은 임금의 차액에 해당하는 금원인 7,433,830원 및 이에 대한 지연손해금을 지급할 의무가 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "그 후 1년 동안은 하루 8,200원을 지급하되, 원고들의 근무시간은 하루 8시간으로 하고" -/
  f1 : w.wage = some (.parts [⟨.day, 8200, 480, 0⟩])
  /-- [s21] 원문: "2002. 4. 20.경까지 피고의 반월공장에서 근무하면서" -/
  f2 : w.workTo = some 20020420
  /-- [s33] 원문: "2001. 9. 1.부터 2002. 8. 31.까지는 시간당 2,100원" -/
  f3 : w.statedRate = some 2100

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "원고들은 근로기준법과 최저임금법의 적용을 받는 피고의 근로자라 할 것이다" -/
  a1 : w.worker

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OwesGap w := by
  exact ⟨Or.inr ha.a1, Or.inr ⟨_, .old, _, hf.f1, Or.inl ⟨_, hf.f2, by decide⟩, Or.inr hf.f3, by decide, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wage := some (.parts [⟨.day, 8200, 480, 0⟩])
    workTo := some 20020420
    statedRate := some 2100
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2005Na4141
