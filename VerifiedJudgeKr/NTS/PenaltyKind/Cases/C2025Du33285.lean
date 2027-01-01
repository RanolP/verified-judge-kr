import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2025-08-14 선고 2025두33285 (취득세등부과처분취소[취득세 경정처분 중 본세 부분이 취소되었을 때 과소신고 가산세 부분도 취소되어야 하는지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-08-14_2025두33285.md` (sha256 `2a42f4b638198ee5…`).
문장 대장: `docs/nts47/ledger/2025두33285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2025Du33285

namespace I1

/-!
## 쟁점 2025두33285-1 — 검증용(사후 검증)

법원의 결론: 위법
[s26] 원문: "과소신고 가산세 부분을 취소한다"

이 판결이 스스로 세운 법리로 증명함: cancelledBaseNoPenalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "취득세에 관한 과소신고 가산세" -/
  f1 : w.kind = some .underReport
  /-- [s15] 원문: "제1심은 이 사건 취득세 경정처분 중 본세에 관한 부분 및 납부불성실 가산세 부분과 이 사건 지방교육세 경정처분에 관하여 납세고지서의 필요적 기재사항(산출근거)을 누락한 하자가 있다고 보아, 이 사건 취득세 경정처분 중 과소신고 가산세 102,878,520원을 초과하는 부분(= 1,282,329,430원) 및 이 사건 지방교육세 경정처분을 취소하고" -/
  f2 : w.baseCancelled = some true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  have b := h.2.1
  simp only [BaseDue, hf.f1] at b
  exact b.1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    baseCancelled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2025Du33285
