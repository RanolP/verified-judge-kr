import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-04-27 선고 2021다229618 (근로자지위확인등)

원문: precedent-kr `민사/대법원/대법원_2023-04-27_2021다229618.md` (sha256 `c73a8956a38008bc…`).
문장 대장: `docs/tort766/ledger/2021다229618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da229618

namespace I3

/-!
## 쟁점 2021다229618-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s24] 원문: "위와 같은 원심의 판단은 정당하고 거기에 상고이유 주장과 같은 소멸시효기간 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 소 제기일(권리행사일)을 말하는 문장이 없다. 판결문은 진정서 제출일인 2014. 6. 24. 당시 원고가 불법행위를 현실적·구체적으로 인식했다고 인정하기 어렵다는 원심 판단(s23)만 적고 있어 ¬ ShortLapsed w의 w.claimDate를 채울 수 없다. 2014. 6. 24.부터 3년이 되는 2017. 6. 24.까지는 단기 시효기간이 지나지 않는다는 점만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "2014. 6. 24. 당시 원고가 차별적 처우의 불법행위가 이루어졌다는 사실을 현실적, 구체적으로 인식하였다고 인정하기 어렵다고 보아" -/
  a1 : ∀ k, w.knewOn k → 20140624 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 20170624 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2021Da229618
