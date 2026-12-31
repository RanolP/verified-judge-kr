import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2013-09-12 선고 2012두12884 (도시계획시설사업 실시계획인가 고시처분 무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2013-09-12_2012두12884.md` (sha256 `2652e26f3554e1eb…`).
문장 대장: `docs/plan48/ledger/2012두12884.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2012Du12884

namespace I1

/-!
## 쟁점 2012두12884-1 — 보정용

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s15] 원문: "토지소유자 동의 요건의 구비 여부에 관해 중대하고 객관적으로 명백한 하자가 있어 이로 인하여 이 사건 도시계획시설사업 실시계획인가가 당연무효가 된다고 보기는 어렵다"

**미증명** (no_facts): 동의자 수·소유자 총수나 동의 요건을 둘러싼 사정을 적은 구절이 없고 결론만 있다. 그 결론(중대·명백한 흠이 없다)을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 도시계획시설사업 실시계획인가를 하였음" -/
  f1 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두12884-2 — 보정용

법원의 결론: 실시계획 인가가 위법하다
[s23] 원문: "이 사건 도시계획시설결정의 적법성이 인정되는 범주를 벗어나는 것이므로, 이는 위법하다"

이 판결이 스스로 세운 법리로 증명함: members_golf
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 도시계획시설사업 실시계획인가를 하였음" -/
  f1 : w.planApproved = some true
  /-- [m1] 원문: "구 국토의 계획 및 이용에 관한 법률(2011. 4. 14. 법률 제10599호로 개정되기 전의 것) 제2조 제6호 (라)목, 제30조, 제88조" -/
  f2 : w.law = some .land
  /-- [s20] 원문: "27홀 규모의 회원제 골프장을 설치하는 내용인" -/
  f3 : w.golf = some .members

theorem holding (w : World) (hf : Findings w) : UnlawfulUnlessSpecial w := by
  intro h
  exact Or.inr (Or.inl (Or.inr (Or.inr ⟨hf.f2, hf.f3, h⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    golf := some .members
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012두12884-3 — 보정용

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s29] 원문: "이 사건 도시계획시설사업 실시계획인가처분이 그 흠이 중대·명백하여 당연무효라고 볼 수는 없다"

**미증명** (rule_gap): 순환: 흠이 명백한지가 다툰 점이고 `¬ planClear`(s28)는 그 결론이다. 법리가 제시된 적이 없다는 사정(s26)에서 명백성을 끌어내는 규칙이 없다. 시행자 지정과 시설결정이 당연무효가 아니라는 것도 따로 있어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 도시계획시설사업 실시계획인가를 하였음" -/
  f1 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.UrbanPlan.Cases.C2012Du12884
