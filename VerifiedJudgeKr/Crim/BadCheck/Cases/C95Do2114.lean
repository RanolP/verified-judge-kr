import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1996-03-08 선고 95도2114 (부정수표단속법위반·상해·폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1996-03-08_95도2114.md` (sha256 `3824983b89a89847…`).
문장 대장: `docs/badcheck2/ledger/95도2114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C95Do2114

namespace I1

/-!
## 쟁점 95도2114-1 — 보정용

법원의 결론: 그 죄는 다른 죄의 판결이 확정되기 전에 성립했다
[s36] 원문: "형법 제37조 후단의 경합범을 적용하여 2개의 형을 선고하여야 할 것이다"

**미증명** (no_facts): 발행일과 도로교통법위반 약식명령의 확정일이 판결문에 적혀 있지 않다. 확정 뒤에 제시되었다는 것만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C95Do2114
