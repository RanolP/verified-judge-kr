import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-05-29 선고 2004다33469 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-05-29_2004다33469.md` (sha256 `0464514d5a98a82d…`).
문장 대장: `docs/tort766/ledger/2004다33469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2004Da33469

namespace I1

/-!
## 쟁점 2004다33469-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s27] 원문: "이와 같은 취지에서 피고 국가의 소멸시효 항변을 받아들인 원심판결은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "원고들의 국가배상법에 따른 배상청구권" -/
  f1 : w.basis = .tort
  /-- [s23] 원문: "피고 국가 소속 행정부의 국방장관" -/
  f2 : w.debtor = .state
  /-- [s32] 원문: "소제기시점인 2001. 2. 17." -/
  f3 : w.claimDate = some 20010217

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "1951. 12. 16. 유죄판결을 선고한 점 등 제반 사정을 앞서 본 법리에 비추어 보면, 원고들은 적어도 위 유죄판결이 선고된 시점에는 거창사건의 손해와 가해자 및 그 가해행위가 불법행위인 점 등을 모두 알았다고 봄이 상당하고" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19511216
  /-- [s23] 원문: "피고 국가가 원고들의 권리 행사나 시효의 중단을 불가능 또는 현저히 곤란하게 하거나 그런 조치가 불필요하다가 믿게 할 만한 언동을 하였다고 보기 어려울 뿐만 아니라, 객관적으로 원고들이 권리행사를 할 수 없는 장애사유가 있었다거나 권리행사를 기대할 수 없는 상당한 사정이 있었다고 단정하기도 어렵다" -/
  a2 : ¬ w.obstructed ∧ ∀ d, ¬ w.barLiftedOn d
  /-- [s26] 원문: "피고 국가가 원고들의 위 청구 부분에 대하여 소멸시효 완성을 주장하는 것이 현저히 부당하거나 불공평하게 되는 경우에 해당한다고 보기 어렵고" -/
  a3 : ¬ w.grosslyUnfair
  /-- [s25] 원문: "원고들의 국가배상법에 따른 배상청구권의 시효가 완성된 이후에 피고가 그 시효의 이익을 포기하거나 그 시효를 원용하지 아니할 것 같은 태도를 보인 것이라고 평가할 수 없으며" -/
  a4 : ¬ w.waived
  /-- [s25] 원문: "원고들의 국가배상법에 따른 배상청구권의 시효가 완성된 이후에 피고가 그 시효의 이익을 포기하거나 그 시효를 원용하지 아니할 것 같은 태도를 보인 것이라고 평가할 수 없으며" -/
  a5 : ∀ d, ¬ w.trustGivenOn d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ ¬ w.waived ∧ NoBarGround w := by
  refine ⟨?_, ha.a4, ha.a2.1, ha.a3, fun d => ⟨ha.a2.2 d, ha.a5 d⟩⟩
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 20010217 hf.f1 hk hf.f3 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20010217
    knewOn := fun d => d = 19511216 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19511216, rfl, by decide⟩, ⟨id, fun _ h => h⟩, id, id, fun _ h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다33469-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s32] 원문: "그 판시와 같은 이유로 피고 국가의 소멸시효 항변을 받아들인 원심의 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "저질렀다는 불법행위에 관한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s31] 원문: "피고 국가가" -/
  f2 : w.debtor = .state
  /-- [s31] 원문: "이 사건 소제기시점인 2001. 2. 17." -/
  f3 : w.claimDate = some 20010217

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "피고 국가가 1960년대 초부터 1970년대 말까지 원고들을 비롯한 거창사건 희생자 유족들에 대하여 저질렀다는 불법행위에 관한 손해배상청구권의 경우 이에 관한 5년의 장기소멸시효가 이미 완성하였고" -/
  a1 : ∃ t, w.tortOn t ∧ t ≤ 19791231

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨t, ht, hle⟩ := ha.a1
  refine lapsed_of_long w (long_lapsed_intro w t 20010217 hf.f1 ht hf.f3 ?_)
  rw [longYears_of_public_debtor w (by simp [hf.f2])]
  exact addYears_lt_of_le hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20010217
    tortOn := fun d => d = 19791231 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19791231, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2004Da33469
