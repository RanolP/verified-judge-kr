import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1973-01-16 선고 72도2705 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1973-01-16_72도2705.md` (sha256 `94682a766437a2a7…`).
문장 대장: `docs/badcheck2/ledger/72도2705.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C72Do2705

namespace I1

/-!
## 쟁점 72도2705-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "공동정범의 성립을 인정할 수 있는 자료가 될수 있을 것임에도 불구하고(공소장 변경하여 피고인을 공동정범으로 소추하고 있다) 만연히 범죄의 증명이 없다고 하여 무죄를 선고한 원심판결에는 필경 채증법칙을 어겨 판결에 영향을 미쳤다"

**미증명** (court_undetermined): 날인한 사실이 공동정범을 인정할 자료가 될 수 있다고만 하고 채증법칙 위반으로 파기환송했다. 공모·공동가공이 있었다고 결론 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항, 형법 제30조" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C72Do2705
