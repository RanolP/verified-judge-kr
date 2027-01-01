import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2004-12-23 선고 2004다46601 (구상금등)

원문: precedent-kr `민사/대법원/대법원_2004-12-23_2004다46601.md` (sha256 `11a918ef23c9a9d7…`).
문장 대장: `docs/guar428/ledger/2004다46601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2004Da46601

namespace I1

/-!
## 쟁점 2004다46601-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에도 미친다
[s11] 원문: "보증채무의 부종성에 의하여 위와 같은 채권포기 또는 채무면제의 효과는 위 피고에게도 그 효력이 있다고 판단하고"

이 판결이 스스로 세운 법리로 증명함: workout_not_exception
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 주채무자인 참가인과 사이에 체결된 이 사건 기업개선작업약정에 의하여 이 사건 회사채의 이자 중 연 11%를 초과하는 잔여 4%의 이자 금 1,010,869,563원에 대한 구상금채권을 포기하였거나 그 채무를 면제하였으므로" -/
  f1 : w.cut = .agreement

theorem holding (w : World) (hf : Findings w) : w.fullPromise ≠ some true → CutReaches w := by
  exact cutReaches_of_agreement w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .agreement }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2004Da46601
