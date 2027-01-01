import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1984-10-10 선고 84누552 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-10_84누552.md` (sha256 `fe7486f240ba186a…`).
문장 대장: `docs/pit88/ledger/84누552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu552

namespace I1

/-!
## 쟁점 84누552-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "다시 실지매수인들 명의로 소유권이전등기를 하여준 것은 양도소득세의 과세대상인 유상양도라고 할 수 없다고 판단하였는바, 원심의 이와 같은 인정과 판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 명의신탁을 해지하고 1982.2.23 동인들 명의로 위 신탁해지를 원인으로 한 소유권이전등기절차를 경료한 사실" -/
  f1 : w.form = some .trustReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .trustReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu552
