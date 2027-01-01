import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1990-07-27 선고 90도720 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1990-07-27_90도720.md` (sha256 `61454b9b9084b112…`).
문장 대장: `docs/dui44/ledger/90도720.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C90Do720

namespace I1

/-!
## 쟁점 90도720-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "원심의 이와 같은 인정 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s8] 원문: "피고인의 이 사건 범행당시의 혈중알콜농도는 0.021퍼센트(혈액 1밀리리터에 대하여 알콜이 0.21밀리그램)로 계산되므로" -/
  f3 : ∃ v b, w.bac = some (.withOther (.widmark 21 v) b)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "수사보고서의 기재는 믿을 수 없고 달리 이점을 인정할 증거가 없다고 판단하였는바, 관계증거와 기록에 의하면 원심의 이와 같은 인정 판단은 정당한 것으로 수긍이 되고" -/
  a1 : ¬ w.otherOk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  obtain ⟨v, b, hv⟩ := hf.f3
  have hn : ∀ t, 21 < t → ¬ BacAtLeast w t := fun t ht =>
    not_bacAtLeast_of_both w t b _ hv (fun p => absurd p.1 (by omega)) (fun p => ha.a1 p.2)
  intro ⟨_, ho⟩
  rcases ho with h | h
  · exact hn 50 (by decide) h.2
  · exact hn 30 (by decide) h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bac := some (.withOther (.widmark 21 false) 50) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90도720-2 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "원심의 이와 같은 인정 판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): ¬ Refusal w를 끌어내려면 주체 요건이 '술에 취한 상태에 있는 자'인 구 제109조 제3호 시기(1985. 2. 5.~1990. 11. 1.)임이 정해져야 하는데, 판결문에 행위일도, 구법 표기도, 적용 벌칙 조문(참조조문은 제41조 제1항·제2항과 시행령 제31조뿐)도 없다. 선고일로 시기를 정하지 않으므로 SuspicionEra w가 아님을 보일 수 없고, 상당한 이유(w.suspicion)에 관한 판단 구절도 없다. 구 제109조 주체 요건이 빠진다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "같은법시행령 제31조에 규정된 술에 취한 상태(혈액 1밀리리터에 대하여 알콜이 0.5밀리그램 이상)에 있었다는 점에 부합되는 수원지방검찰청 검찰주사보 손석락 작성의 수사보고서의 기재는 믿을 수 없고 달리 이점을 인정할 증거가 없다고 판단하였는바, 관계증거와 기록에 의하면 원심의 이와 같은 인정 판단은 정당한 것으로 수긍이 되고" -/
  a1 : ¬ OverLimit w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ (Art109Era w ∧ OverLimit w) := by
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit, BacAtLeast]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DrunkDriving.Cases.C90Do720
