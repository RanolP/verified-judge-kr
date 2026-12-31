import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-11-10 선고 2011다54686 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-11-10_2011다54686.md` (sha256 `c648ea66a63449e4…`).
문장 대장: `docs/tort766/ledger/2011다54686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da54686

namespace I2

/-!
## 쟁점 2011다54686-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 소멸시효 중단사유에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: payment_order_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s13] 원문: "검사는 피고에 대하여 혐의 없음의 처분을 하고" -/
  f2 : w.debtor = .privateParty
  /-- [s13] 원문: "원고를 무고 및 간통 혐의로 기소하였으며" -/
  f3 : w.creditor = .privateParty
  /-- [s21] 원문: "이 사건 손해배상금의 지급을 구하는 지급명령을 신청하였으나" -/
  f4 : w.claimKind = some .paymentOrder
  /-- [s21] 원문: "원고가 2007. 9. 21. 서울서부지방법원 2007차13455호로 이 사건 손해배상금의 지급을 구하는 지급명령을 신청하였으나" -/
  f5 : w.claimDate = some 20070921
  /-- [s21] 원문: "지급명령신청서가 2007. 11. 13. 각하되었으나" -/
  f6 : w.dismissedOn = some 20071113
  /-- [s21] 원문: "2008. 3. 18. 이 사건 소를 제기하였으므로" -/
  f7 : w.refiledDate = some 20080318

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 이 사건 손해배상청구는 간통과 무고죄에 대한 무죄판결이 확정된 때에야 비로소 사실상 가능하게 되었다고 보아야 하며, 그 결과 원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권은 무죄판결이 확정된 2004. 9. 24.부터 소멸시효가 진행된다" -/
  a1 : ∀ k, w.knewOn k → 20040924 ≤ k
  /-- [s13] 원문: "원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권" -/
  a2 : ∀ t, w.tortOn t → 20000221 ≤ t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefiledInterrupted w := by
  have hp := longYears_of_private w hf.f2 hf.f3
  refine ⟨⟨_, hf.f4, Or.inr rfl⟩, 20070921, 20071113, 20080318, hf.f5, hf.f6, hf.f7, .running _ ?_ ?_, by decide, by decide, by decide⟩
  · intro ⟨_, k, hk, hlt⟩
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a1 k hk) (by decide)))
  · intro ⟨_, t, ht, hlt⟩
    rw [hp] at hlt
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a2 t ht) (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimKind := some .paymentOrder
    claimDate := some 20070921
    dismissedOn := some 20071113
    refiledDate := some 20080318
    knewOn := fun d => d = 20040924
    tortOn := fun d => d = 20000221 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun k hk => Nat.le_of_eq (Eq.symm hk), fun k hk => Nat.le_of_eq (Eq.symm hk)⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2011Da54686
