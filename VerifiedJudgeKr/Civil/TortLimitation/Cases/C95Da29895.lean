import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-12-12 선고 95다29895 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1997-12-12_95다29895.md` (sha256 `743dad5229d582de…`).
문장 대장: `docs/tort766/ledger/95다29895.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da29895

namespace I3

/-!
## 쟁점 95다29895-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s28] 원문: "피고의 소멸시효 항변은 신의성실의 원칙에 반하는 권리남용으로서 허용되지 않는다고 보아야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 불법행위로 인한 피고의 손해배상채무" -/
  f1 : w.basis = .tort
  /-- [s27] 원문: "원고는 1990. 1. 23. 이 사건 소를 제기한 사실" -/
  f2 : w.claimDate = some 19900123

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "단기소멸시효기간이 경과하기 전에 채무자인 피고가 적극적으로 채권자인 원고의 소 제기 등 시효 중단 조치가 불필요하다고 믿게 하고 이를 위 소청심사위원회에 의한 구제절차의 종료시까지 미루도록 유인하는 행동을 하였다고 할 것이고" -/
  a1 : w.obstructed
  /-- [s28] 원문: "단기소멸시효를 원용하여 채무 이행을 거절하는 것은 현저히 부당하다고 할 것이므로" -/
  a2 : w.grosslyUnfair
  /-- [s26] 원문: "1981. 4.경 이 사건 계약에 기하여 자신이 판매한 물품들에 관하여 부과된 각종의 세금을 부담한 때에 위 불법행위로 인한 손해 및 가해자를 알았다고 할 것이므로" -/
  a3 : ∃ k, w.knewOn k ∧ 19810401 ≤ k ∧ k ≤ 19810430

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19900123
    obstructed := True
    grosslyUnfair := True
    knewOn := fun d => d = 19810401 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨trivial, trivial, ⟨19810401, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C95Da29895
