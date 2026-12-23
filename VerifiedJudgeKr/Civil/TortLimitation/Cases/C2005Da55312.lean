import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2007-11-16 선고 2005다55312 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2007-11-16_2005다55312.md` (sha256 `d083a9baba1408ef…`).
문장 대장: `docs/tort766/ledger/2005다55312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da55312

namespace I1

/-!
## 쟁점 2005다55312-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "‘불법행위를 한 날’은 위 판결이 확정된 2000. 9. 8.이고, ‘원고가 그로 인한 손해 및 가해자를 안 날’ 역시 그 무렵이라고 판단한 것은 정당하고, 거기에 상고이유의 주장과 같은 법리오해 등의 위법이 없다"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. 법원은 기산점('불법행위를 한 날'은 2000. 9. 8., 안 날도 그 무렵)만 판단했고, 소 제기가 그로부터 시효기간 안이라는 사실은 적지 않았다. 그래서 ¬ Lapsed w를 끌어낼 수 없다. 안 날은 '그 무렵'이라고만 해 한 날짜로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고의 피고에 대한 불법행위를 원인으로 하는 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s15] 원문: "피고 산하 ○○군 교육청 관리과 경리계 소속 지방기능직 10급 공무원인 소외인" -/
  f2 : w.debtor ≠ .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "‘불법행위를 한 날’은 위 판결이 확정된 2000. 9. 8.이고" -/
  a1 : w.tortOn 20000908
  /-- [s20] 원문: "위 소송의 판결이 확정된 때에 비로소 손해의 결과발생이 현실화되었다고 볼 것이고, 원고 명의의 소유권이전등기의 말소를 명하는 판결이 2000. 9. 8. 확정되었음은 앞서 본 바와 같으므로" -/
  a2 : ∀ t, w.tortOn t → 20000908 ≤ t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20050908 → ¬ LongRunOut w c := by
  intro c hc ⟨_, t, ht, hlt⟩
  rw [longYears_of_public_debtor w hf.f2] at hlt
  have h : c ≤ addYears t 5 := Nat.le_trans hc (Nat.add_le_add_right (ha.a2 t ht) 50000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .localGov
    tortOn := fun d => d = 20000908 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2005Da55312
