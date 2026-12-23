import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2024-06-20 선고 2022도12175 (교통사고처리특례법위반(치상)[백색실선 침범이 교통사고처리 특례법 제3조 제2항 단서 제1호의 처벌특례 배제사유인 ‘통행금지를 내용으로 하는 안전표지 위반’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2024-06-20_2022도12175.md` (sha256 `a1540580f7adef73…`).
문장 대장: `docs/traffic3/ledger/2022도12175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2022Do12175

namespace I1

/-!
## 쟁점 2022도12175-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s43] 원문: "처벌특례에 따라 검사의 공소제기는 그 절차가 법률의 규정을 위반하여 무효인 때에 해당한다"

이 판결이 스스로 세운 법리로 증명함: white_line
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "이로 인한 업무상과실치상죄에 대하여는 처벌특례가 적용된다" -/
  f1 : w.charge = .injury
  /-- [s42] 원문: "단서 제1호에서 규정한 ‘통행금지를 내용으로 하는 안전표지’를 위반하여 운전한 경우에 해당하지 않으므로" -/
  f2 : w.raised = some [.clause .sign]
  /-- [s43] 원문: "이 사건 당시 피고인이 운전한 승용차" -/
  f3 : w.accusedDrove = true
  /-- [s43] 원문: "이 사건 당시 피고인이 운전한 승용차" -/
  f4 : w.whileDriving = true
  /-- [s43] 원문: "피고인이 운전한 승용차가 자동차종합보험에 가입되어 있었음은 원심이 인정한 바와 같으므로" -/
  f5 : ({ kind := .comprehensive } : Policy) ∈ w.policies
  /-- [s42] 원문: "피고인이 진로변경을 금지하는 안전표지인 백색실선을 넘어 주행한 것" -/
  f6 : ∀ k, k ∈ w.disobeyedSigns → k = .laneChangeLine

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s43] 원문: "자동차종합보험에 가입되어 있었음은 원심이 인정한 바와 같으므로, 처벌특례에 따라" -/
  a1 : w.art4Policy ({ kind := .comprehensive } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inr ⟨⟨⟨hf.f3, Or.inl hf.f4, Or.inl hf.f1⟩, insured_intro w _ hf.f5 rfl ha.a1⟩, ?_⟩
  simp only [RaisedFail4, hf.f2]
  intro g hg hm
  simp at hg
  subst hg
  obtain ⟨k, hk, hs⟩ := hm.2.1
  have h := hf.f6 k hk
  subst h
  exact hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .sign]
    policies := [{ kind := .comprehensive }]
    disobeyedSigns := [.laneChangeLine]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2022Do12175
