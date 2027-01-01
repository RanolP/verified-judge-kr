import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-06-05 선고 2025두33014 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2025-06-05_2025두33014.md` (sha256 `c9bea8fbce52370e…`).
문장 대장: `docs/nts81/ledger/2025두33014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2025Du33014

namespace I1

/-!
## 쟁점 2025두33014-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s21] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 국세기본법 제81조의15 제3항 제3호 규정의 해석과 적용"

이 판결이 스스로 세운 법리로 증명함: limitation_nofault, wait_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "과세예고통지가 있은 시점은 2022. 5. 2.이었는데" -/
  f1 : ∃ d, w.dispDate = some d ∧ 20220502 ≤ d
  /-- [s20] 원문: "과세전적부심사 절차를 거치지 않은 채 과세예고통지를 하고 1주일 만에 이 사건 처분으로 나아간 것" -/
  f2 : w.reviewStage = some .beforeClaimDeadline
  /-- [s20] 원문: "국세 부과제척기간 만료일까지 남은 기간이 3개월 이하라는 점을 들어" -/
  f3 : w.waitRaised = some [.limitation]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "별다른 이유 없이 후속 절차를 지연시킨 것으로 보일 뿐 과세예고통지가 늦어질 수밖에 없었던 정당한 사유가 증명되었다고 볼 수 없다" -/
  a1 : ¬ w.noFaultReason

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : WaitDefect w := by
  refine ⟨Or.inl ?_, ⟨_, hf.f2, by decide⟩, fun g hg he => ?_⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · rw [hf.f3] at hg
    simp at hg
    subst hg
    exact ha.a1 he.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20220509
    reviewStage := some .beforeClaimDeadline
    waitRaised := some [.limitation] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2025Du33014
