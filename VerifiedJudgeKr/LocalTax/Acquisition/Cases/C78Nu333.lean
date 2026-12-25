import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1979-12-26 선고 78누333 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-12-26_78누333.md` (sha256 `0a7d135b53797d50…`).
문장 대장: `docs/acq7/ledger/78누333.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C78Nu333

namespace I1

/-!
## 쟁점 78누333-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s14] 원문: "원심의 위 사실인정과 판단결과는 능히 수긍이 가고"

**미증명** (other): 다툼은 담보로 형식상 배서받은 사람이 과점주주인지이다. ¬canExercise·¬sharesAcquired는 "실질상 소유권을 취득한 것이 아니다"라는 판단 하나로 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이건 주권을" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C78Nu333
