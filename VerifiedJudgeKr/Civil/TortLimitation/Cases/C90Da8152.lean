import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1991-03-22 선고 90다8152 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1991-03-22_90다8152.md` (sha256 `9d1546e5c5792cf5…`).
문장 대장: `docs/tort766/ledger/90다8152.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C90Da8152

namespace I2

/-!
## 쟁점 90다8152-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s45] 원문: "불법행위 사실을 확정적으로 알게 되었다고 인정하였는 바, 이는 정당하고"

**미증명** (no_facts): 판결문에 원고가 이 사건 소를 제기한 날(권리행사일, claimDate)을 말하는 구절이 없다. 법원은 안 날이 패소판결이 확정된 1986. 8. 19.이라는 원심 인정을 수긍했을 뿐 소 제기가 그로부터 3년 안이라는 사실은 적지 않았다. 그래서 ¬ ShortLapsed w를 끌어낼 수 없다. 1989. 8. 19.까지는 단기 기간이 지나지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "직무집행상의 불법행위로 인하여 발생한 것이므로 피고는 국가배상법에 따라 원고가 입은 손해를 배상할 책임이 있다고 판단하였다" -/
  f1 : w.basis = .tort
  /-- [s29] 원문: "피고 소속 공무원인" -/
  f2 : w.debtor ≠ .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "물품대금지급청구 소송을 제기하였다가 그 패소판결이 확정되므로써 비로소 피고소속 공무원인" -/
  a1 : ∀ k, w.knewOn k → 19860819 ≤ k
  /-- [s44] 원문: "그 패소판결이 확정되므로써 비로소 피고소속 공무원인" -/
  a2 : w.knewOn 19860819

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 19890819 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .localGov
    knewOn := fun d => d = 19860819 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, by simp [model, World.base]⟩, ⟨?_, rfl⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C90Da8152
