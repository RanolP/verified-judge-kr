import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1979-09-25 선고 78도2623 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1979-09-25_78도2623.md` (sha256 `3069acbadc2cb448…`).
문장 대장: `docs/badcheck2/ledger/78도2623.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C78Do2623

namespace I1

/-!
## 쟁점 78도2623-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "위 발행일로부터 5년이 경과함으로써 이 건 범죄의 공소시효가 완성된다고 할 것인 바"

**미증명** (rule_gap): 죄가 발행한 때 성립한다는 법리는 규칙에 있으나 다른 죄의 확정판결과 비교하는 데만 쓰인다. 공소시효의 기산과 완성에 관한 규칙과 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부정수표단속법 제2조 제2항 위반의 위 범죄" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C78Do2623
