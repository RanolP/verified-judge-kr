import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2007-04-12 선고 2006다81974 (임금)

원문: precedent-kr `민사/대법원/대법원_2007-04-12_2006다81974.md` (sha256 `90927c6ba84cd22d…`).
문장 대장: `docs/overt56/ledger/2006다81974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2006Da81974

namespace I1

/-!
## 쟁점 2006다81974-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s17] 원문: "비고정적인 임금이므로 통상임금에 속한다고 할 수 없고"

**미증명** (no_facts): 지급일 전 퇴직자에게 일할 지급을 하지 않는지(proRata)를 말하는 구절이 없어 재직조건만으로 고정성이 깨진다고 할 수 없다. "실제 근무성적에 의하여 지급 여부와 지급액이 달라지는"(s17)은 재직·근속 조건을 그렇게 평가한 결론이고 실제 근로의 양에 따른 변동을 말하지 않으므로 variesWithActual로 받지 않았다. 1년 근속 조건은 2012다89399(s68)에 따르면 고정성을 깨지 않는다. 종래 법리가 적용된다는 것만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "근로자들이 상여금 지급일까지 근무하였는지 여부" -/
  f1 : w.employedCond = some true
  /-- [s3] 원문: "서울고법 2006. 11. 10. 선고" -/
  f2 : w.lowerRuling = some 20061110
  /-- [s17] 원문: "상여금이 통상임금에 포함되지 아니한다고 판단한 것은 정당하고" -/
  f3 : w.parallel = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldDoctrine w := by
  exact ⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    employedCond := some true
    lowerRuling := some 20061110
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다81974-2 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s18] 원문: "주휴수당은 모두 통상임금에 포함되지 아니한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "소정 근무일수의 개근 여부에 따라 그 지급 여부가 결정되는 주휴수당" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고법 2006. 11. 10. 선고" -/
  f2 : w.lowerRuling = some 20061110
  /-- [s18] 원문: "모두 통상임금에 포함되지 아니한다고 판단한 것은 정당하고" -/
  f3 : w.parallel = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 20061110
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006다81974-3 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s18] 원문: "모두 통상임금에 포함되지 아니한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "근로자가 월차휴가일에 근로를 할 것인지 여부를 선택함에 따라 그 지급 여부가 결정되는 월차수당" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고법 2006. 11. 10. 선고" -/
  f2 : w.lowerRuling = some 20061110
  /-- [s18] 원문: "모두 통상임금에 포함되지 아니한다고 판단한 것은 정당하고" -/
  f3 : w.parallel = some false

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f3⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 20061110
    parallel := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2006Da81974
