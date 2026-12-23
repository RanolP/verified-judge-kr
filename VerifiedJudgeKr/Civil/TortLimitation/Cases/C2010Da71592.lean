import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-12-09 선고 2010다71592 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-12-09_2010다71592.md` (sha256 `e307ae8e42de7372…`).
문장 대장: `docs/tort766/ledger/2010다71592.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da71592

namespace I1

/-!
## 쟁점 2010다71592-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "이러한 원심판결에는 단기소멸시효의 기산점에 관한 법리를 오해하여 판결 결과에 영향을 미친 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "2008. 3. 12. 이 사건 소가 제기되었으므로" -/
  f1 : w.claimDate = some 20080312
  /-- [s10] 원문: "원고가 이 사건 폭행으로 인한 손해배상청구를 한다는 것은" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "2007. 7. 25. 무죄판결(같은 법원 2006노1427 판결)을, 2007. 10. 11. 상고기각판결(대법원 2007도6560 판결)을 각 선고받은 사실 등을 알 수 있는바, 이러한 사실관계를 위 법리에 비추어 보면, 가해 경찰관들의 주장대로 원고의 무고죄가 유죄로 인정되는 경우에는 원고가 가해 경찰관들이나 피고에 대하여 손해배상청구를 한다고 하더라도 손해배상을 받을 수 없고 오히려 가해 경찰관들에게 손해를 배상해 주어야 할 입장에 놓일 수도 있게 되므로, 이와 같은 상황 아래서 원고가 이 사건 폭행으로 인한 손해배상청구를 한다는 것은 사실상 불가능하다고 보이고, 따라서 원고의 이 사건 손해배상청구는 무고죄에 대한 무죄판결이 확정된 때에야 비로소 사실상 가능하게 되었다고 보아야 하며, 그 결과 원고의 이 사건 손해배상청구권은 그 때부터 소멸시효가 진행된다고 할 것이다" -/
  a1 : ∀ k, w.knewOn k → 20070725 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  apply not_short_of_knew w 20080312 hf.f1
  intro k hk
  exact Nat.le_trans (by decide) (Nat.add_le_add_right (ha.a1 k hk) 30000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20080312 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da71592
