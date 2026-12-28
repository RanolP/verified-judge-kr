import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1992-11-10 선고 92도1342 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1992-11-10_92도1342.md` (sha256 `f09105c8bd7c809f…`).
문장 대장: `docs/badcheck2/ledger/92도1342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C92Do1342

namespace I1

/-!
## 쟁점 92도1342-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s13] 원문: "피고인에 대한 허위신고죄는 범죄로 되지 아니한다고 판단하여 이 부분에 관하여 무죄의 선고 를 하였는 바, 원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 규칙에서 주체가 아니라고 하려면 발행명의인인 법인의 대표자로서 신고한 것이 아니고 발행명의인과 공모하지도 않았어야 하는데, 이를 말하는 인정 구절이 없다. 판결문은 피고인이 발행인이 아니라고만 적었다(s13).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s13] 원문: "이 사건 수표의 발행인이 아닌 피고인" -/
  f2 : w.reporter ≠ some .drawer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C92Do1342
