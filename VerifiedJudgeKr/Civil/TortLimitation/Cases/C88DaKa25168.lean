import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1990-01-12 선고 88다카25168 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1990-01-12_88다카25168.md` (sha256 `a5ba7346dd84f80d…`).
문장 대장: `docs/tort766/ledger/88다카25168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C88DaKa25168

namespace I1

/-!
## 쟁점 88다카25168-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s17] 원문: "피고의 소멸시효항변을 배척한 것은 정당하다"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다(s10의 '10년이 경과한 후 원고가 이 사건 소를 제기하였으니'는 피고의 항변이고 날짜도 없다). 법원은 기산점(불법행위를 한 날과 손해를 안 날이 모두 말소판결이 확정된 1986.8.경)만 판단했다. 그래서 ¬ Lapsed w를 끌어낼 수 없다. 1989.8.1.까지는 단기·장기 기간이 모두 지나지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 공무원의 직무상 과실에 인한 것임을 전제로 위 등기가 말소됨으로써 담보권을 상실하는 손해를 입었다 하여 손해배상의 청구를 한 것이 이 사건 내용이다" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고산하 대구 남산 제 1동장" -/
  f2 : w.debtor ≠ .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고의 위 근저당권설정등기 말소의무가 1986.8.경 원고의 패소판결로 확정되었음은 앞에서 본 바와 같으므로 위 근저당권은 그 패소판결이 확정된 때에 비로소 말소될 것이 현실화되었다" -/
  a1 : ∀ t, w.tortOn t → 19860801 ≤ t
  /-- [s22] 원문: "위 근저당권설정등기의 말소를 명하는 판결이 확정된 때에 비로서 원고는 손해의 발생을 알았다고 할 것이므로" -/
  a2 : ∀ k, w.knewOn k → 19860801 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 19890801 → ¬ ShortRunOut w c ∧ ¬ LongRunOut w c := by
  intro c hc
  refine ⟨?_, ?_⟩
  · intro ⟨_, k, hk, hlt⟩
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hc (Nat.add_le_add_right (ha.a2 k hk) 30000)))
  · intro ⟨_, t, ht, hlt⟩
    rw [longYears_of_public_debtor w hf.f2] at hlt
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hc (Nat.le_trans (by decide : (19890801 : Nat) ≤ 19860801 + 50000) (Nat.add_le_add_right (ha.a1 t ht) 50000))))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .localGov
    knewOn := fun d => d = 19860815
    tortOn := fun d => d = 19860815 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C88DaKa25168
