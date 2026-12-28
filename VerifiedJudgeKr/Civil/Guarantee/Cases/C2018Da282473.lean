import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2019-03-14 선고 2018다282473 (물품대금[근보증에 기한 연대보증채무의 이행을 구하는 사안])

원문: precedent-kr `민사/대법원/대법원_2019-03-14_2018다282473.md` (sha256 `b6d6a4967f1a280e…`).
원심: 창원지방법원 2018-09-21 선고 2017나61307, precedent-kr `민사/하급심/창원지방법원_2018-09-21_2017나61307.md` (sha256 `6647d8fa45dfca86…`).
문장 대장: `docs/guar428/ledger/2018다282473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2018Da282473

namespace I1

/-!
## 쟁점 2018다282473-1 — 보정용

법원의 결론: 방식 때문에 무효가 되지 않는다
[s15] 원문: "이 사건 계약서에 피고의 명판과 법인인감도장을 날인한 것도 ‘보증인의 기명날인’이 있는 경우에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: seal_by_agent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2016. 10. 5.경 이 사건 계약서를 작성하였고" -/
  f1 : w.writing = true
  /-- [s8] 원문: "소외 2가 이 사건 계약서의 연대보증인란에 연대보증의 의사로 피고의 명판과 법인인감도장을 날인한" -/
  f2 : w.sealMark = .other
  /-- [s21] 원문: "이 사건 계약서의 연대보증인란에 피고의 명판과 법인인감도장을 날인한" -/
  f3 : w.electronic = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "피고의 보증의사가 표시된 이 사건 계약서" -/
  a1 : w.expresses
  /-- [s15] 원문: "피고로부터 적법한 대리권을 수여받은 소외 1 또는 그로부터 허락을 받은 소외 2가" -/
  a2 : w.sealAuthorized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FormVoid w := by
  refine not_formVoid_of_met w ⟨hf.f1, ha.a1, Or.inr (Or.inr ⟨hf.f2, ha.a2⟩), fun e => ?_⟩
  have h := e.1
  rw [hf.f3] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writing := true
    sealMark := .other
    expresses := True
    sealAuthorized := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다282473-2 — 보정용

법원의 결론: 최고액이 서면으로 특정되지 않았다
[s23] 원문: "이 사건 계약서에는 보증채무의 최고액이 특정되었다고 할 수 없다"

**미증명** (other): 순환. 다툰 점이 계약서에 최고액이 특정되었는지이고, 최고액이 명시되지 않았다는 사실에 평가 술어 ¬ capFixed(a2)를 더하면 곧 결론이 된다. 그래서 미증명으로 두고, 민법의 적용·불확정 채무의 보증·최고액이 명시되지 않음만 부분 증명했다(a2는 쓰지 않았다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2016. 10. 5.경 이 사건 계약서를 작성하였고" -/
  f1 : 20161001 ≤ w.madeOn ∧ w.madeOn ≤ 20161031
  /-- [s21] 원문: "성호건설이 원고에 대하여 현재 및 장래에 부담하는 레미콘대금 지급의무를 연대보증할 의사로" -/
  f2 : w.personal = true
  /-- [s21] 원문: "총레미콘의 공급량이나 보증채무의 최고액은 기재되어 있지 않았고" -/
  f3 : w.capStated = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "피고는 성호건설이 원고에 대하여 부담하는 불확정한 채무에 대하여 연대보증한 것인데" -/
  a1 : w.openEnded
  /-- [s21] 원문: "달리 보증채무의 최고액이 얼마인지를 추단할 수 있는 기재가 전혀 없었던 사실" -/
  a2 : ¬ w.capFixed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CivilRegime w ∧ w.openEnded ∧ w.capStated = false := by
  refine ⟨⟨?_, hf.f2⟩, ha.a1, hf.f3⟩
  have h := hf.f1.1
  simp only [civilFrom]
  exact Nat.le_trans (by decide) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20161005
    openEnded := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C2018Da282473
