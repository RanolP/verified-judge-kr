import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1987-11-24 선고 87도2127 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1987-11-24_87도2127.md` (sha256 `19712e3bf92c85de…`).
문장 대장: `docs/badcheck2/ledger/87도2127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C87Do2127

namespace I1

/-!
## 쟁점 87도2127-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s11] 원문: "2매의 수표에 대하여 유죄의 선고를 한 조치는 그 결과에 있어 정당하다"

**미증명** (no_facts): 제시기간 준수, 지급거절 사유, 결과의 예견을 말하는 인정 구절이 없다. 법원은 기망에 의하여 발행되었더라도 부도가 된 이상 죄책을 면할 수 없다고만 했다(s9, s10).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C87Do2127
