import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2014-09-04 선고 2012두26166 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-09-04_2012두26166.md` (sha256 `6389d1fdcd154461…`).
문장 대장: `docs/devcharge5/ledger/2012두26166.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2012Du26166

namespace I1

/-!
## 쟁점 2012두26166-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s16] 원문: "원고는 위 규정에서 정한 사업시행자의 지위를 승계한 자로서 그 승계 시까지 발생한 개발이익을 포함하여 산정한 전체의 개발부담금을 납부할 의무가 있다고 보아야 하므로"

이 판결이 스스로 세운 법리로 증명함: trustee_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 신탁계약에 따라 이 사건 토지에 관한 소유권이전등기를 마친 수탁자" -/
  f1 : w.position = some .ownerOperator

theorem holding (w : World) (hf : Findings w) : LiableByPosition w := by
  exact ⟨_, hf.f1, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .ownerOperator }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2012Du26166
