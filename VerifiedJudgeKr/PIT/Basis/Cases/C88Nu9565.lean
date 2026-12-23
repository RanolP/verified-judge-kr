import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-07-25 선고 88누9565 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-25_88누9565.md` (sha256 `84d2ed3b01c28f52…`).
문장 대장: `docs/pit96/ledger/88누9565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu9565

namespace I1

/-!
## 쟁점 88누9565-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s11] 원문: "피고가 양도의 실지거래가액을 바로 위 주식의 시가로 단정하여 인정하였음은 위법하다고 판시하였는 바, 이와 같은 원심의 판단은 위와 같은 견해를 따른 것으로서 정당한 조치이고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준과 적용 시기에 따라 갈린다. 판결문에는 양도일도 소득세법의 개정 표기도 없어 기준시가 원칙 시기(StdEra w)를 세울 수 없다. 과세관청이 쓴 기준(w.assessed)도 정할 수 없다: 판결문은 '피고가 양도의 실지거래가액을 바로 위 주식의 시가로 단정하여 인정하였음'이라고만 하는데, 이는 실지거래가액을 기준으로 삼은 것인지 기준시가(상속세법 시행령 제5조 제1항의 시가)를 그 금액으로 평가한 것인지 가를 수 없고, 취득가액을 무엇으로 잡았는지도 없다(그래서 이 구절을 w.assessed에 관한 인정사실로 옮기지 않았다). 판결의 중심 법리(경영권과 함께 양도한 대금은 주식만의 시가가 아니다, 비상장주식 기준시가에 상속세법 시행령 제5조 제1항은 준용되지 않는다)는 규칙에 없다. 기준시가 원칙 시기이고 양쪽 모두 실지거래가액으로 과세했다면 위법하다는 조건부 명제만 부분 증명했다. 시기 표기가 없다는 점만으로 ¬ DealKind w 등이 공허하게 증명되지만 법원의 이유가 아니어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고를 포함한 소외 희운개발주식회사의 전 주주들이 그 전 주식과 위 회사 및 경영권 일체를 소외 장성원 등에게 금 1,300,000,000원에 양도한 사실" -/
  f1 : w.asset = .share
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.transferDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "소득세법시행령 제170조 제4항 각호의 사유와" -/
  a1 : ¬ FilingGround w
  /-- [s24] 원문: "소득세법시행령 제170조 제4항 각호의 사유와" -/
  a2 : ¬ DealGround w
  /-- [s25] 원문: "같은 조 제1항 단서 소정의 사유가 없으므로" -/
  a3 : ¬ MixedOk w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w → w.assessed = .actual → Unlawful w := by
  intro hS hA
  simp only [Unlawful, hA]
  exact Or.inr ⟨hS, ha.a1, Or.inl ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    assessed := .actual }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_, ?_, ?_⟩⟩
  · intro h
    cases h <;> simp_all [EraB, EraC, EraD, StdEra, LawHas, Has, model, World.base]
  · intro h
    cases h.1 <;> simp_all [EraB, EraC, EraD, StdEra, LawHas, Has, model, World.base]
  · intro h
    have h1 := h.1.1.1
    simp [LawHas, Has, model, World.base] at h1

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu9565
