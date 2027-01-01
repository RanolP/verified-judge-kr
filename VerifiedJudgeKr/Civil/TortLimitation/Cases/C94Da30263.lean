import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1995-02-10 선고 94다30263 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_1995-02-10_94다30263.md` (sha256 `90bb3ab2a0915e5d…`).
문장 대장: `docs/tort766/ledger/94다30263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C94Da30263

namespace I1

/-!
## 쟁점 94다30263-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s9] 원문: "기록에 의하여 살펴보면 원심의 사실인정은 정당한 것으로 수긍이 가며, 그 판단 또한 위와 같은 견해에 입각한 것으로 보여 옳고"

이 판결이 스스로 세운 법리로 증명함: knowing_capacity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1991. 7. 24. 이 사건 소를 제기하기 약 9년 전에 발생한 이 사건 교통사고" -/
  f1 : w.claimDate = some 19910724

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 인식능력이나 판단능력은 정상인의 그것에 훨씬 미치지 못하였으므로, 그 때까지는 비록 원고가 이 사건 사고로 부상당하였다는 사실을 알게 되었다 하더라도 그런 정도로는" -/
  a1 : ∀ d, w.ableToKnow d → 19890101 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  refine ⟨19910724, hf.f1, not_done_of_unknown (n := 19890101) (fun e he => ?_) (by decide)⟩
  exact .incapable (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19910724
    ableToKnow := fun d => 19890101 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C94Da30263
