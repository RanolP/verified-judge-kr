import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-10-14 선고 2010다48561 (보증금등반환)

원문: precedent-kr `민사/대법원/대법원_2010-10-14_2010다48561.md` (sha256 `db063d3a802e9f4a…`).
문장 대장: `docs/tort766/ledger/2010다48561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da48561

namespace I1

/-!
## 쟁점 2010다48561-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "그때부터 원고의 피고에 대한 손해배상청구권의 단기소멸시효가 진행한다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 소 제기일(claimDate)을 말하는 구절이 없다. 법원은 단기시효의 기산점(2006. 4. 14.)만 판단했고 권리행사가 그로부터 3년 안이라는 사실은 적지 않았다. 그래서 ¬ ShortLapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "피고를 상대로 불법행위에 기한 손해배상을 구하기" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "관련 형사판결이 확정된 2006. 4. 14. 비로소 그로 인한 손해 등을 현실적·구체적으로 인식하였다고 보아" -/
  a1 : w.knewOn 20060414
  /-- [s32] 원문: "관련 형사판결이 확정된 2006. 4. 14. 비로소 그로 인한 손해 등을 현실적·구체적으로 인식하였다고 보아" -/
  a2 : ∀ k, w.knewOn k → 20060414 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20090414 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a2 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20060414 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da48561
