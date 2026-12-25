import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-05-08 선고 97다36613 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-05-08_97다36613.md` (sha256 `e520fab1b8ed8bed…`).
문장 대장: `docs/tort766/ledger/97다36613.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C97Da36613

namespace I1

/-!
## 쟁점 97다36613-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "위 피고들의 소멸시효항변을 배척한 조치는 옳다고 여겨지고"

이 판결이 스스로 세운 법리로 증명함: realized
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1993. 1. 7.이라고 할 것이고, 그로부터 이 사건 소제기일까지 아직 10년이 경과하지 아니하였음이 역수상 명백하다" -/
  f1 : ∃ c, w.claimDate = some c ∧ c ≤ addYears 19930107 10
  /-- [s12] 원문: "위 망 소외 1을 상속한 피고 1, 피고 2, 피고 3, 피고 4, 피고 5, 피고 6은 각 그 상속지분에 따라" -/
  f2 : w.debtor = .privateParty
  /-- [s12] 원문: "위 사망한 사람들과 원고 7 및 그와 앞서 본 가족관계에 있는 나머지 원고들이 입은 손해" -/
  f3 : w.creditor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "위 부실시공으로 인한 손해의 발생이 현실화된 시점은 이 사건 사고가 발생한 1993. 1. 7.이라고 할 것이고" -/
  a1 : w.tortOn 19930107
  /-- [s16] 원문: "소멸시효의 기산점이 되는 불법행위를 한 날이라 함은 외견상의 가해행위가 이루어진 날이 아니라 그로 인한 손해의 발생이 객관적으로 현실화되었을 때를 가리키는 것으로 보아야 할 것인데, 이 사건에 있어서 위 부실시공으로 인한 손해의 발생이 현실화된 시점은 이 사건 사고가 발생한 1993. 1. 7.이라고 할 것이고" -/
  a2 : ∀ t, w.tortOn t → 19930107 ≤ t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LongLapsed w := by
  obtain ⟨c, hc, hle⟩ := hf.f1
  refine not_long_of_tort w c hc (fun t ht => ?_)
  rw [longYears_of_private w hf.f2 hf.f3]
  exact le_addYears_of_le (ha.a2 t ht) hle

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19940101
    tortOn := fun d => d = 19930107 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19940101, rfl, by decide⟩, rfl, rfl⟩, ⟨rfl, fun t ht => Nat.le_of_eq ht.symm⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C97Da36613
