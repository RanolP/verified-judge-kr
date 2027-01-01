import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1992-07-14 선고 92누3120 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-14_92누3120.md` (sha256 `d75c8017eb4e43e1…`).
문장 대장: `docs/cit67/ledger/92누3120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C92Nu3120

namespace I1

/-!
## 쟁점 92누3120-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s9] 원문: "법인의 대표자에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: receiver_exception
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 정리회사의 관리인이었던 원고" -/
  f1 : w.position = some .receiver

theorem holding (w : World) (hf : Findings w) : ¬ w.leftTrusteeRole → ¬ DeemedRep w := by
  simp [DeemedRep, Representative, ReceiverRep, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .receiver }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C92Nu3120
