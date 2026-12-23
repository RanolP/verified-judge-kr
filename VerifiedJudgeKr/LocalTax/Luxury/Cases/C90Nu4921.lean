import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1990-12-11 선고 90누4921 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-11_90누4921.md` (sha256 `2f5291697d9e3cf8…`).
문장 대장: `docs/lux13/ledger/90누4921.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C90Nu4921

namespace I1

/-!
## 쟁점 90누4921-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "원고에게 주거 이외의 목적에 공할 의사가 있었다고 할 수 없다는 원심의 판단은 정당하다"

**미증명** (no_facts): 취득일(납세의무 성립일)이 판결문에 없고 '개정되기 전의 것' 표기도 없어 적용 조문 버전을 고를 수 없다. 그래서 30일 내 용도변경 단서(1994년 이후 문언)가 적용되지 않는다는 것을 끌어낼 수 없어 ¬ Excepted w 전체는 증명되지 않는다. 선고일은 쓰지 않는다. 부분 증명은 제외 사유가 성립하려면 납세의무 성립일이 1994. 1. 1. 이후여야 한다는 것(곧 구 시행령 제84조의3 제1항 제2호 단서의 '주거 이외 용도 목적 승계취득'으로는 제외되지 않는다는 것)까지다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 이 사건 대지와 주택을 주거 이외의 용도에 공할 목적으로 승계취득한 것이라고 인정하지 아니한 것이며" -/
  f1 : w.ground = .house
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawBefore = none
  /-- [s9] 원문: "원고가 이 사건 토지와, 주택을 취득한 지 얼마 지나지 않아서" -/
  f4 : w.dwelling = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 주거 이외의 목적에 공할 목적으로 이 사건 대지와 주택을 취득하였다던가 원고에게 주거 이외의 목적에 공할 의사가 있었다고 할 수 없다는 원심의 판단은 정당하다" -/
  a1 : ¬ w.nonResidentialPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w → ∃ d, w.date = some d ∧ 19940101 ≤ d := by
  intro h
  have hg := hf.f1
  have hd := hf.f2
  have hl := hf.f3
  cases h with
  | housePurpose _ _ hs hp => exact absurd hp ha.a1
  | houseConvert30 _ _ hv _ =>
    cases hdt : w.date with
    | none => simp [DecreeV, LawV, inForce, hd, hl, hdt] at hv
    | some d =>
      simp only [DecreeV, LawV, inForce, hd, hl, hdt] at hv
      rcases hv with h1 | h1 <;> exact ⟨d, rfl, Nat.le_trans (by decide) h1.1⟩
  | houseConvert60 _ _ hv _ =>
    cases hdt : w.date with
    | none => simp [LawV, inForce, hl, hdt] at hv
    | some d =>
      simp only [LawV, inForce, hl, hdt] at hv
      exact ⟨d, rfl, Nat.le_trans (by decide) hv.1⟩
  | _ => simp_all

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .house
    dwelling := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C90Nu4921
