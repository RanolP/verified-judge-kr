import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1998-02-13 선고 96누14401 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-13_96누14401.md` (sha256 `8c540e11d76cb567…`).
문장 대장: `docs/pit88/ledger/96누14401.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu14401

namespace I1

/-!
## 쟁점 96누14401-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s14] 원문: "재산분할에 의한 자산의 이전이 양도소득세 과세대상이 되는 유상양도에 포함된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: division
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "혼인 중에 형성한 재산을 분할하기로 하면서 원고들 각자의 단독 명의로 되어 있던 이 사건 각 부동산을 위와 같이 상대방에게 이전하여 주기로 약정하고 그 약정에 따라 각 소유권이전등기를 거친 사실" -/
  f1 : w.form = some .propertyDivision

theorem holding (w : World) (hf : Findings w) : w.excessSettled = false → ¬ Transfer w := by
  intro hx h; have h1 := h.1.2; simp [Onerous, hf.f1, hx] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .propertyDivision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu14401
