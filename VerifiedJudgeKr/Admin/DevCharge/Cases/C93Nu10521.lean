import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-10-08 선고 93누10521 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-10-08_93누10521.md` (sha256 `5bf1ce52f3b2eb39…`).
문장 대장: `docs/devcharge5/ledger/93누10521.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu10521

namespace I1

/-!
## 쟁점 93누10521-1 — 검증용(사후 검증)

법원의 결론: 처분의 상대방은 납부 의무자가 아니다
[s16] 원문: "그를 개발부담금 납부의무자로 볼 수 없다고 한 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고는 토지를 임차하여 사업을 시행한 데 불과하여" -/
  f1 : w.position = some .borrowerOperator

theorem holding (w : World) (hf : Findings w) : ¬ w.specialCircumstance → ¬ Liable w := by
  exact fun hs => not_liable_of_position w ⟨_, hf.f1, rfl⟩ hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .borrowerOperator }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu10521
