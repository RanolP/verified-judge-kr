import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2006-09-22 선고 2004두4727 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두4727.md` (sha256 `330279c22ad2bd87…`).
문장 대장: `docs/gift38/ledger/2004두4727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2004Du4727

namespace I1

/-!
## 쟁점 2004두4727-1 — 보정용

법원의 결론: 처분 근거 규정의 과세요건을 갖췄다(처분 적법)
[s11] 원문: "그와 같이 얻은 이익은 증여세 회피목적에 관계없이 위 규정에 의한 증여세 과세대상이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: negative_as_zero, no_avoidance_intent, share_value_comparison
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제41조" -/
  f1 : w.lawBefore = some 6048
  /-- [s11] 원문: "위 규정에 의한 증여세 과세대상이 된다" -/
  f2 : w.basis = .specificCorp
  /-- [s11] 원문: "소외 1, 소외 2가 소외 회사에 대한 이 사건 채무를 면제해 줌으로 인하여" -/
  f3 : w.deal = .corpDeal
  /-- [s11] 원문: "소외 1, 소외 2가 소외 회사에 대한 이 사건 채무를 면제해 줌으로 인하여" -/
  f4 : w.corpAct = .debtRelief
  /-- [s20] 원문: "소외 회사의 주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f5 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "소외 회사의 주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f6 : w.valueAfter = some 1924
  /-- [s20] 원문: "이 사건 채무면제로 인하여 증가된 1주당 가액을 1,924원으로 계산한 것" -/
  f7 : w.taxedPerShare = some 1924

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "주주인 원고와 특수관계에 있는 소외 1, 소외 2" -/
  a1 : Related w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SpecGain w := by
  have _ := hf.f2
  have _ := ha.a1
  refine Or.inl ⟨?_, -2440, 1924, 1924, hf.f5, hf.f6, hf.f7, by decide, by decide⟩
  simp [lawOff, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6048
    basis := .specificCorp
    deal := .corpDeal
    corpAct := .debtRelief
    valueBefore := some (-2440)
    valueAfter := some 1924
    taxedPerShare := some 1924
    ties := [.lineal] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  exact Or.inl ⟨.lineal, by simp [model, World.base], trivial⟩

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2004두4727-3 — 보정용

법원의 결론: 과세요건을 갖추지 못했거나 제외 규정에 해당한다(처분 위법)
[s20] 원문: "이 사건 채무면제로 인하여 증가된 1주당 가액을 1,924원으로 계산한 것은 정당하고"

**미증명** (no_facts): 피고가 이익으로 보아야 한다고 한 1주당 증가분(부수의 절대치가 줄어든 부분을 포함한 값)이 판결문에 적혀 있지 않다. 피고 상고이유의 내용도 소개되어 있지 않다. 그래서 w.taxedPerShare를 옮길 수 없고 ¬ Taxable w를 끌어낼 수 없다. 1,924원을 넘는 증가분은 이익 요건을 못 갖춘다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제41조" -/
  f1 : w.lawBefore = some 6048
  /-- [s20] 원문: "소외 회사의 주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f2 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "소외 회사의 주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f3 : w.valueAfter = some 1924

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ t, w.taxedPerShare = some t → 1924 < t → ¬ ShareGain w := by
  have _ := hf.f1
  intro t ht h
  exact not_shareGain_of_excess w (-2440) 1924 t hf.f2 hf.f3 ht (by simpa using h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6048
    valueBefore := some (-2440)
    valueAfter := some 1924 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.CapitalDeal.Cases.C2004Du4727
