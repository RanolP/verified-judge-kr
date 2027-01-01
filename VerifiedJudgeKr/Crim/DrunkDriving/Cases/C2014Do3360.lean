import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2014-06-12 선고 2014도3360 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2014-06-12_2014도3360.md` (sha256 `326f6f8f72989567…`).
문장 대장: `docs/dui44/ledger/2014도3360.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2014Do3360

namespace I1

/-!
## 쟁점 2014도3360-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s31] 원문: "이러한 원심판결에는 논리와 경험칙을 위반하여 사실을 잘못 인정하거나 음주운전에 있어서 혈중알코올농도의 입증에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 제148조의2의 농도별 형은 자전거에 서지 않으므로 `Tier w t`에는 차가 자전거가 아니라는 사실(w.vehicle)이 필요하다. 인정사실 문장(s26)은 "차량"이라고만 하고, 승용차라는 말은 공소사실 요지(s8, 당사자 주장)에만 있다. 전제를 보태지 않고 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "피고인은 차량을 운전하다가 2012. 9. 22. 08:30경 진행방향 오른쪽에 주차되어 있는 차량을 충돌하고도" -/
  f1 : w.actDate = some 20120922
  /-- [s26] 원문: "피고인은 차량을 운전하다가" -/
  f2 : w.operation = some .drove
  /-- [s29] 원문: "피고인은 이 사건 차량을 운전할 당시 적어도 혈중알코올농도 0.1% 이상의 술에 취한 상태에 있었다고 봄이 상당하다" -/
  f3 : ∃ b, w.bac = some (.found b) ∧ 100 ≤ b
  /-- [m1] 원문: "제148조의2 제2항 제2호" -/
  f4 : w.penalty = some .art148_2

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TierInForce w 100 ∧ BacAtLeast w 100 := by
  refine ⟨Or.inr (Or.inl ⟨rfl, ?_⟩), ?_⟩
  · simp [Era2011, byVersion, hf.f1]
  · obtain ⟨b, hb, h⟩ := hf.f3
    exact ⟨_, hb, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20120922
    operation := some .drove
    penalty := some .art148_2
    bac := some (.found 100) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2014Do3360
