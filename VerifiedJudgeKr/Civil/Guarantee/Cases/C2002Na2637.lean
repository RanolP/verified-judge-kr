import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 광주고등법원 2002-08-21 선고 2002나2637 (구상금)

원문: precedent-kr `민사/하급심/광주고등법원_2002-08-21_2002나2637.md` (sha256 `7c0402176223ddb3…`).
문장 대장: `docs/guar428/ledger/2002나2637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2002Na2637

namespace I1

/-!
## 쟁점 2002나2637-1 — hold-out(사후 검증)

법원의 결론: 주채무의 변경으로 보증채무가 소멸했다
[s25] 원문: "주채무의 부담 내용이 사후적으로 확장 내지 가중되는 쪽으로 변경되어 주채무의 동일성이 실질적으로 상실되었거나 혹은 주계약의 내용이 중대하게 변경되어 효력을 상실하였다고 할 것이고"

**미증명** (other): 순환. 다툰 점이 곧 바뀐 주채무가 실질적 동일성을 잃었는지(w.identityLost)이고, 이 평가를 사실에서 끌어내는 규칙이 없다. 법원의 평가를 전제로 받으면 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "수정계약을 체결한 후 피고 등의 동의도 없이" -/
  f1 : w.changed = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.changed = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    changed := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2002Na2637
