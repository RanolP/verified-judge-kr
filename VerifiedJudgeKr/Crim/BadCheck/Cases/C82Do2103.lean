import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-06-14 선고 82도2103 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-06-14_82도2103.md` (sha256 `bb332f6bb6226658…`).
문장 대장: `docs/badcheck2/ledger/82도2103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C82Do2103

namespace I1

/-!
## 쟁점 82도2103-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s20] 원문: "이건 수표의 사용을 묵시적으로 승인한 것이라고 단정하기 어렵고"

**미증명** (vocab_gap): 양수인들이 피고인 모르게 금액을 적고 직인을 찍어 피고인 명의로 수표를 발행한 사실(s18)이 있으나, 다른 사람이 명의를 모용해 발행했고 피고인은 발행하지 않았다는 점을 적을 값이 없다. role의 corpSigner는 수표에 적힌 대표자를 모두 포함하여 오히려 주체로 보게 되고, outsider로 고르면 주체라는 쟁점의 결론을 전제로 받는 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "부정수표단속법 제2조 제2항 위반으로 기소된" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C82Do2103
