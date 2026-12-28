import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1984-02-28 선고 83도2565 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1984-02-28_83도2565.md` (sha256 `d447816126a2a5ba…`).
문장 대장: `docs/badcheck2/ledger/83도2565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C83Do2565

namespace I1

/-!
## 쟁점 83도2565-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s14] 원문: "피고인에게 무죄를 선고한 원심조치는 정당하고"

**미증명** (vocab_gap): 퇴임한 대표이사의 명의를 회사 임직원이 모용해 발행했다는 사정을 적을 값이 없다. role의 corpSigner는 수표에 적힌 대표자를 모두 포함하고, outsider로 고르면 주체라는 쟁점의 결론을 전제로 받는 순환이 된다. 이 사건에서 누가 발행했는지를 인정한 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조" -/
  f1 : w.charge = .illegal ∨ w.charge = .dishonor ∨ w.charge = .negligent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C83Do2565
