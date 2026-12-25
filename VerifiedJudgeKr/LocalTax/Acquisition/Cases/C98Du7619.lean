import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1999-12-28 선고 98두7619 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-28_98두7619.md` (sha256 `fc545ea382acb71f…`).
문장 대장: `docs/acq7/ledger/98두7619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du7619

namespace I1

/-!
## 쟁점 98두7619-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s9] 원문: "위 지방세법 규정에서 말하는 주주로부터 주식을 취득한 경우에 해당하지 않는다 할 것이다"

**미증명** (other): 다툼은 차명 주식의 명의개서가 주식 취득인지(명의회복에 불과한지)이다. nameRecoveryOnly나 "실질주주"에 따른 취득 전 지분율은 그 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 1에게로 개서하였다는 것인바" -/
  f1 : w.subject = .shares
  /-- [s9] 원문: "원고 1에게로 개서하였다는 것인바" -/
  f2 : w.sharesAcquired

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C98Du7619
