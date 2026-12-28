import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-04-26 선고 82도3239 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-04-26_82도3239.md` (sha256 `e9ac355e06f92888…`).
문장 대장: `docs/badcheck2/ledger/82도3239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C82Do3239

namespace I1

/-!
## 쟁점 82도3239-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s13] 원문: "지급되지 아니하는 결과가 발생할지도 모른다는 것을 알고도 이를 발행한 것이라고 보여진다"

**미증명** (no_facts): 순환: 범의(예견)가 쟁점이고, 이를 말하는 구절은 법원의 결론뿐이다. 수표금액에 상당한 예금과 확보책이 없었다는 사실(s13)을 예견으로 잇는 규칙이 없다. 제시기간 안의 제시를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "의 대표사원으로 종사하면서 발행한 이 사건 수표" -/
  f2 : w.role = some .corpSigner
  /-- [s13] 원문: "피고인이 이건 수표를 발행할 당시" -/
  f3 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C82Do3239
