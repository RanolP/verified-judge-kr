import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2004-11-26 선고 2004도4693 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2004-11-26_2004도4693.md` (sha256 `64b067e1f8440772…`).
문장 대장: `docs/traffic3/ledger/2004도4693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2004Do4693

namespace I1

/-!
## 쟁점 2004도4693-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "이 사건 공소제기는 형사소송법 제327조 제2호 소정의 공소제기 절차가 법률의 규정에 위반하여 무효인 때에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사람을 상해에 이르게 한 교통사고로서 교통사고처리특례법 제3조 제1항, 제2항 단서 제1호의 사유가 있다고 하여 공소가 제기된 사건" -/
  f1 : w.charge = .injury
  /-- [s9] 원문: "피고인이 신호를 위반하여 차량을 운행함으로써 사람을 상해에 이르게 한 교통사고로서 교통사고처리특례법 제3조 제1항, 제2항 단서 제1호의 사유가 있다고 하여 공소가 제기된 사건" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s9] 원문: "이 사건 교통사고 당시 피고인이 운행하던 차량" -/
  f3 : w.accusedDrove = true
  /-- [s9] 원문: "이 사건 교통사고 당시 피고인이 운행하던 차량" -/
  f4 : w.whileDriving = true
  /-- [s9] 원문: "피고인이 운행하던 차량은 교통사고처리특례법 제4조 제1항 본문 소정의 자동차종합보험에 가입되어 있었으므로" -/
  f5 : ({ kind := .comprehensive } : Policy) ∈ w.policies
  /-- [s9] 원문: "피고인이 신호를 위반하여 차량을 운행한 사실이 없다는 점이 밝혀지게 되고" -/
  f6 : w.ranRed = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인이 신호를 위반하여 차량을 운행한 사실이 없다는 점이 밝혀지게 되고" -/
  a1 : ¬ w.signalViolated
  /-- [s9] 원문: "교통사고처리특례법 제4조 제1항 본문 소정의 자동차종합보험에 가입되어 있었으므로" -/
  a2 : w.art4Policy ({ kind := .comprehensive } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inr ⟨⟨⟨hf.f3, Or.inl hf.f4, Or.inl hf.f1⟩, insured_intro w _ hf.f5 rfl ha.a2⟩, ?_⟩
  simp only [RaisedFail4, hf.f2]
  intro g hg hm
  simp at hg
  subst hg
  cases hm.2.1 with
  | inl h => exact ha.a1 h
  | inr h => simp [hf.f6] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    policies := [{ kind := .comprehensive }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2004Do4693
