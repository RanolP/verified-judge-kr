import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1998-03-24 선고 95누15704 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-24_95누15704.md` (sha256 `94b3e73e789c50da…`).
문장 대장: `docs/nts47/ledger/95누15704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C95Nu15704

namespace I2

/-!
## 쟁점 95누15704-2 — hold-out(사후 검증)

법원의 결론: 위법
[s9] 원문: "원고에게 제2차 납세의무를 지울 수 없다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: secondTierFixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 각 국세에 대한 가산세는 사업의 양도·양수 후에 비로소 양도인에게 부과·고지된 것" -/
  f1 : w.penaltyNotifiedAfterTransfer = some true

theorem holding (w : World) (hf : Findings w) : ¬ SecondaryLiable w := by
  intro h
  exact absurd (hf.f1.symm.trans h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penaltyNotifiedAfterTransfer := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C95Nu15704
