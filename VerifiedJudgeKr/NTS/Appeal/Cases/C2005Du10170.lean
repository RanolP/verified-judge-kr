import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2006-04-14 선고 2005두10170 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-14_2005두10170.md` (sha256 `c98d0aa3ea61dcdc…`).
문장 대장: `docs/nts55/ledger/2005두10170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2005Du10170

namespace I1

/-!
## 쟁점 2005두10170-1 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s17] 원문: "따로 전심절차를 거치지 아니하였다 하더라도 위 각 법인세 부분에 관한 이 사건 소가 부적법하다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1998년도, 1999년도 및 2001년도 귀속 법인세에 관한 이 사건 2002. 10. 2.자 증액경정처분" -/
  f1 : w.tax = .national
  /-- [s21] 원문: "원고의 청구 중 재조사가 필요한 부분을 제외한 나머지 청구를 받아들이지 아니하였다는 것이므로" -/
  f2 : w.priorMerits = true
  /-- [s15] 원문: "증액된 세액을 다시 증액하는 내용의 이 사건 증액재경정처분이 이루어지자" -/
  f3 : w.supersedes = true
  /-- [s15] 원문: "이에 대한 전심절차를 따로 거치지 아니한 채 바로 이 사건 소송을 제기하였다" -/
  f4 : (w.claim .review).made = false
  /-- [s15] 원문: "이에 대한 전심절차를 따로 거치지 아니한 채 바로 이 사건 소송을 제기하였다" -/
  f5 : (w.claim .tribunal).made = false
  /-- [s15] 원문: "위 2002. 10. 2.자 증액경정처분에 의하여 증액된 세액을 다시 증액하는 내용의 이 사건 증액재경정처분" -/
  f6 : w.priorPair = some .raised

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고가 2002. 10. 2.자 경정처분에 불복하여 국세심판원 심판을 청구하면서 주장한 위법사유는 ‘분식회계로 인한 지급이자, 상여 등의 누락 및 가공 매출에 대한 손금산입 및 익금불산입’으로서 원고가 이 사건 소를 통하여 그 취소를 구하는 2003. 5. 1.자 증액재경정처분에 대하여 주장하는 위법사유와 공통된다는 것인바" -/
  a1 : w.commonGround

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExhaustOk w := by
  exact exhaustOk_of_excused w (.superseding hf.f3 hf.f2 (Or.inl ha.a1) (by simp [IndependentPair, hf.f6]) (by simp [hf.f6]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorMerits := true
    supersedes := true
    priorPair := some .raised
    commonGround := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두10170-2 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s24] 원문: "이 사건 소 중 2000년도 귀속 법인세 부분도 부적법하다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: excuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2000년도 귀속 법인세를 부과하는 내용의 증액경정처분을 하자" -/
  f1 : w.tax = .national
  /-- [s21] 원문: "원고의 청구 중 재조사가 필요한 부분을 제외한 나머지 청구를 받아들이지 아니하였다는 것이므로" -/
  f2 : w.priorMerits = true
  /-- [s20] 원문: "이에 불복하여 따로 전심절차를 거치지 아니한 채 바로 이 사건 소송을 제기하였으나" -/
  f3 : (w.claim .review).made = false
  /-- [s20] 원문: "이에 불복하여 따로 전심절차를 거치지 아니한 채 바로 이 사건 소송을 제기하였으나" -/
  f4 : (w.claim .tribunal).made = false
  /-- [s20] 원문: "원고는 1998년도, 1999년도 및 2001년도 귀속 법인세에 관한 2002. 10. 2.자 증액경정처분에 불복하여 국세심판청구를 할 당시 2000년도 귀속 법인세에 관한 피고의 과세표준 변경 결정 내용에 대하여도 다투었고" -/
  f5 : w.priorPair = some .otherPeriod

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "사실상 필요한 심리가 마쳐져 국세심판원에게 그 판단의 기회가 부여되었다고 봄이 상당하고" -/
  a1 : w.opportunity
  /-- [s21] 원문: "굳이 따로 전심절차를 밟게 하는 것은 가혹한 것으로 보이는바" -/
  a2 : w.harsh

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExhaustOk w := by
  exact exhaustOk_of_excused w (.general hf.f2 ha.a1 ha.a2 (by simp [IndependentPair, hf.f5]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorMerits := true
    opportunity := True
    harsh := True
    priorPair := some .otherPeriod }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Appeal.Cases.C2005Du10170
