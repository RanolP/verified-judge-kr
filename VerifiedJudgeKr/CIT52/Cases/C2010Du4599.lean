import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2013-10-31 선고 2010두4599 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-31_2010두4599.md` (sha256 `7bab5784c2cd59d8…`).
문장 대장: `docs/cit52/ledger/2010두4599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2010Du4599

namespace I2_Ga

/-!
## 쟁점 2010두4599-2-가 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s47] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 인정이자의 익금산입에 관한 법리를 오해하여 판결에 영향을 미친 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: claim_held
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2005. 2. 19. 대통령령 제18706호로 개정되기 전의 것) 제88조 제1항 제9호" -/
  f1 : w.decreeBefore = some 18706
  /-- [s46] 원문: "제공한 공사용역에 대한 미지급 공사대금채권" -/
  f2 : w.form = .nonCollection

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s46] 원문: "각각 소멸시효가 완성되었으므로" -/
  a1 : w.claimHeld = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp [TypeMet, hf.f2, ha.a1] at ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 18706
    form := .nonCollection
    claimHeld := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2_Ga

namespace IWonGo5

/-!
## 쟁점 2010두4599-원고5 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s25] 원문: "위와 같은 원심판결에 상고이유 주장과 같이 조세특례제한법상의 기부금에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 없다"

**미증명** (no_facts): 1억 원 대여의 약정 이자율·시가 이자율(무상·저율 여부)과 경제적 합리성 결여를 말하는 구절이 없다. 판결문은 대여금으로 본 원심 판단과 인정이자 익금산입을 수긍했을 뿐이다. 특수관계와 대여금 해당은 원심 판단으로만 적혀 있어 판단 전제로 받았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "소외 1 학교법인은 원고와 법인세법상 특수관계에 있는 자" -/
  a1 : Related w
  /-- [s24] 원문: "오히려 특수관계자에 대한 대여금에 해당한다고 판단하여" -/
  a2 : w.form = .lending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Assessments model := by
  exact ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, rfl⟩

#assert_no_extra_axioms consistent

end IWonGo5

end VJK.CIT52.Cases.C2010Du4599
