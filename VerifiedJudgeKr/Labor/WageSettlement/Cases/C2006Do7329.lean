import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-11-30 선고 2006도7329 (근로기준법위반·강제집행면탈·명예훼손·라디오에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-11-30_2006도7329.md` (sha256 `d7626e2b5df15eba…`).
문장 대장: `docs/wage36/ledger/2006도7329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2006Do7329

namespace I1

/-!
## 쟁점 2006도7329-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s17] 원문: "판단한 조치는 정당하고"

**미증명** (circular): 다툰 점(지입차주들이 근로자인가)에 대한 판단 ¬ w.worker를 그대로 전제로 받아야만 ¬ Offense w가 나온다. 근로자성은 여러 사정을 종합한 판단이고, 판결문에는 지입제로 운영되던 회사를 직영제로 바꾸려 했다는 사실만 있다(s15).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전문 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "공소외인 등은 지입차주들로서 근로자로 볼 수 없고" -/
  a1 : ¬ w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도7329-2 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s17] 원문: "피고인에게 책임을 지울 수 없다고 판단한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: unavoidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전문 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "피고인이 그 지급을 위하여 최선의 노력을 다하였으나" -/
  a1 : w.bestEfforts
  /-- [s15] 원문: "지급기일 내에 지급할 수 없었던 불가피한 사정이 있었다고 볼 수 있으므로" -/
  a2 : w.impossible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  exact exempt_of_excused w ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bestEfforts := True
    impossible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2006Do7329
