import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-03-27 선고 89누8071 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누8071.md` (sha256 `fbab8f6cef51bdcb…`).
문장 대장: `docs/pit96/ledger/89누8071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu8071

namespace I1

/-!
## 쟁점 89누8071-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "피고가 원고의 이 사건 양도거래를 위 시행령 제170조 제4항 제2호 소정의 국세청장이 지정한 거래에 해당함을 이유로 하여 실지거래가액에 의하여 양도차익을 계산하여서 한 이 사건 과세처분은 위법하다고 할 것이며"

**미증명** (no_facts): 실지거래가액 과세가 Unlawful w이려면 신고 사유가 없고(¬ FilingGround w) 거래 사유도 없어야(¬ DealGround w) 한다. 판결문은 피고가 내세운 제2호(국세청장 지정 거래)만 판단했다. 원고의 신고·증빙 제출 여부를 말하는 구절이 없고, 거래 상대방이 국가·법인인지와 그 가액이 확인되는지(제1호)를 말하는 구절도 없다. 기준시가 원칙 시기이고, 제1호 사유가 아니라면 어느 거래 유형에도 해당하지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 토지를 양도할 당시(1986.1.24.)" -/
  f1 : w.transferDate = some 19860124
  /-- [s9] 원문: "원고가 이 사건 토지를 양도할 당시" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "실지거래가액에 의하여 양도차익을 계산하여서 한 이 사건 과세처분" -/
  f3 : w.assessed = .actual
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 양도거래가 당시 국세청장에 의하여 지정된 투기거래 등의 어느 거래의 어느 유형에 해당된다고 인정되지 아니한다는 것인바" -/
  a1 : ¬ w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ (¬ PublicConfirmed w → ¬ DealKind w) := by
  refine ⟨⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩, ?_⟩
  intro hp k
  have h1 : ¬ DecHas w 12767 19890801 := by simp [DecHas, Has, hf.f1]
  have h2 : ¬ EraC w := by
    intro h
    have h' := h.2.1
    simp [Dec1996, hf.f4, DecHas, Has, hf.f1] at h'
  have h3 : ¬ EraD w := by
    intro h
    have h' := h.2
    simp [LawHas, Has, hf.f1] at h'
  cases k with
  | «public» _ _ h => exact hp h
  | directive _ _ h => exact ha.a1 h
  | directiveOneYear _ _ h _ _ =>
    obtain ⟨t, ht, h⟩ := h
    rw [hf.f1] at ht
    cases ht
    omega
  | specRight _ h _ => exact h1 h
  | specUnregistered _ h _ => exact h1 h
  | specOneYear _ h _ _ => exact h1 h
  | specUnfair _ h _ _ => exact h1 h
  | specRule _ h _ => exact h1 h
  | shortRight h _ _ => exact h2 h
  | shortOneYear h _ _ _ => exact h2 h
  | unfair96 h _ _ => exact h2 h
  | unregistered96 h _ => exact h2 h
  | luxury99 h _ _ => exact h2 h
  | highValue h _ => exact h3 h
  | right00 h _ => exact h3 h
  | unregistered00 h _ => exact h3 h
  | oneYear00 h _ _ => exact h3 h
  | unfair00 h _ => exact h3 h
  | designatedArea h _ _ => exact h3 h
  | threeHouses n h _ _ _ _ => exact h3 h
  | twoHouses n h _ _ _ _ => exact h3 h
  | nonBusiness h _ _ => exact h3 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19860124
    assessed := .actual }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu8071
