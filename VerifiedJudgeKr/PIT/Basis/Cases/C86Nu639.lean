import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1988-10-25 선고 86누639 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-25_86누639.md` (sha256 `30b0f578e3eae054…`).
문장 대장: `docs/pit96/ledger/86누639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu639

namespace I1

/-!
## 쟁점 86누639-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "이를 위 규정 소정의 부동산투기거래에 해당한다고 단정할 수 없다고 판시하고 있는바, 기록에 의하면 위 원심의 사실확정이나 판단은 정당하고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 실지거래가액으로 과세했다는 구절이 없다(쟁점 구조에서 짐작될 뿐이다). 약한 목표 ¬ DealKind w도 구 시행령 제170조 제4항 제1호(법인 등과의 거래)를 배제해야 하는데 취득·양도 상대방이 개인인지 법인인지 말하는 구절이 없다. 제1호를 빼면 어느 거래 유형에도 해당하지 않는다는 점만 부분 증명했다(국세청장 지정 거래가 아니라는 법원 판단 1개를 전제로 받음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1983.12.26. 대금 합계 금 107,000,000원에 양도한 사실" -/
  f1 : w.transferDate = some 19831226
  /-- [s9] 원문: "1983.12.26. 대금 합계 금 107,000,000원에 양도한 사실" -/
  f2 : w.transferPrice = some 107000000
  /-- [s9] 원문: "합계 금 69,000,000원에 매수하여" -/
  f3 : w.acqPrice = some 69000000
  /-- [s9] 원문: "대지 190.9제곱미터와 그 지상 연와조 평옥개 2층 주택 및 점포 186.77제곱미터(이 사건 부동산이다)" -/
  f4 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이를 위 규정 소정의 부동산투기거래에 해당한다고 단정할 수 없다" -/
  a1 : ¬ w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ PublicConfirmed w → ¬ DealKind w := by
  intro hp g
  have h1 : ¬ DecHas w 12767 19890801 := by simp [DecHas, Has, hf.f1]
  have h2 : ¬ EraC w := by
    intro h
    have h' := h.2.1
    simp [Dec1996, hf.f5, DecHas, Has, hf.f1] at h'
  have h3 : ¬ EraD w := by
    intro h
    have h' := h.2
    simp [LawHas, Has, hf.f1] at h'
  cases g with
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
    transferDate := some 19831226
    transferPrice := some 107000000
    acqPrice := some 69000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu639
