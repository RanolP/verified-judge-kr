import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1997-01-21 선고 96누8901 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-01-21_96누8901.md` (sha256 `128748c88fb590c4…`).
문장 대장: `docs/pit88/ledger/96누8901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu8901

namespace I1

/-!
## 쟁점 96누8901-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s13] 원문: "판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: void_contract
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "무효인 이 사건 임야의 양도행위" -/
  a1 : w.void = true

theorem holding (w : World) (ha : Assessments w) : ¬ TransferPre2011 w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    void := true }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu8901
