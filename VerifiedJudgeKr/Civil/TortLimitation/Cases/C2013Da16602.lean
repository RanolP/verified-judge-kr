import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-25 선고 2013다16602 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2013-07-25_2013다16602.md` (sha256 `d956159269012ea7…`).
문장 대장: `docs/tort766/ledger/2013다16602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da16602

namespace I2

/-!
## 쟁점 2013다16602-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s30] 원문: "피고가 소멸시효의 완성을 주장하는 것은 신의성실 원칙에 반하는 권리남용에 해당하여 허용될 수 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "2008. 11. 26. 이 사건 피해자들 중 망 소외 4, 소외 5에 대하여는 직권으로, 나머지 피해자들에 대하여는 진실규명신청에 의하여 이 사건 피해자들 모두를 희생자로 확인하는 진실규명결정이 이루어진 사실" -/
  f1 : w.truthFindingDate = some 20081126
  /-- [s29] 원문: "피고가 피해회복을 위한 입법 등의 아무런 적극적 조치를 취하지 아니하자" -/
  f2 : w.debtor = .state
  /-- [s29] 원문: "2008. 11. 26. 이 사건 피해자들 중 망 소외 4, 소외 5에 대하여는 직권으로, 나머지 피해자들에 대하여는 진실규명신청에 의하여 이 사건 피해자들 모두를 희생자로 확인하는 진실규명결정이 이루어진 사실, 이 사건 피해자들의 유족인 원고들은 진실규명결정 이후 피고가 피해회복을 위한 입법 등의 아무런 적극적 조치를 취하지 아니하자 이 사건 진실규명결정일부터 약 7개월이 지난 시점에서 피고를 상대로 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : ∃ c, w.claimDate = some c ∧ 20081126 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "이 사건 진실규명결정일부터 상당한 기간 내에 이 사건 손해배상청구의 소를 제기한 것으로 보이고" -/
  a1 : ∃ c, w.claimDate = some c ∧ Timely w 20081126 c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc, ht⟩ := ha.a1
  exact Or.inr (Or.inr ⟨20081126, c, relief_of_truth_finding w _ hf.f2 hf.f1, hc, ht⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20081126
    claimDate := some 20090626
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨20090626, rfl, by decide⟩⟩, ⟨⟨20090626, rfl, .special (by simp [model, World.base]) (by decide)⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da16602
