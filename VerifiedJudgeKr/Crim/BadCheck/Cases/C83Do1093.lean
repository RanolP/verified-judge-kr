import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-09-13 선고 83도1093 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-09-13_83도1093.md` (sha256 `097e0f0d96e7fc08…`).
문장 대장: `docs/badcheck2/ledger/83도1093.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C83Do1093

namespace I1

/-!
## 쟁점 83도1093-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s16] 원문: "부정수표단속법의 적용대상이 되지 않는다는 논지 또한 이유없다"

**미증명** (no_facts): 제시기간 안의 제시, 발행인의 지위, 부도의 예견을 말하는 구절이 없다(s10은 판시 범죄사실을 유죄로 인정한 조치를 수긍한다고만 한다). 쟁점인 발행지 흠결의 법리와 그 필드도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "같은법 제2조 제2항의 적용대상에 포함된다" -/
  f1 : w.charge = .dishonor
  /-- [s12] 원문: "무거래를 이유로 지급거절이 되었음을 알 수 있다" -/
  f2 : w.refusal = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RefusedForListedCause w := by
  exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C83Do1093
