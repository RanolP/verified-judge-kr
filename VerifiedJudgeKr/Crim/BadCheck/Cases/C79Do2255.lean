import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1980-04-08 선고 79도2255 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1980-04-08_79도2255.md` (sha256 `638f34c3cec61e0b…`).
문장 대장: `docs/badcheck2/ledger/79도2255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C79Do2255

namespace I1

/-!
## 쟁점 79도2255-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s9] 원문: "피고인이 발행한 이 사건 수표는 부정 수표단속법에서 말하는 부정수표라고 보아야 할 것이요, 따라서, 그 발행에 대한 책임을 물어 마땅하다"

**미증명** (no_facts): 순환: 지급되지 않을 결과를 예견했는지가 쟁점이고, 이를 말하는 구절은 법원의 결론(알고도 발행한 것이라고 보지 못할 바 아니니)뿐이다. 제시기간 안의 제시를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부정수표단속법 제2조 제2항에 규정된 부정수표의 발행이라고 볼 수 없을" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "피고인이 발행한 이 사건 수표" -/
  f2 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C79Do2255
