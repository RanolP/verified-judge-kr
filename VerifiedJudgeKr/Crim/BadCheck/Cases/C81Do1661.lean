import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-09-22 선고 81도1661 (관세법위반ㆍ방위세법위반ㆍ부정수표단속법위반ㆍ특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1981-09-22_81도1661.md` (sha256 `175906a2a01c53dc…`).
문장 대장: `docs/badcheck2/ledger/81도1661.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C81Do1661

namespace I1

/-!
## 쟁점 81도1661-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s18] 원문: "원심이 피고인을 부정수표단속법 위반죄로 의율한 것은 정당하고"

**미증명** (no_facts): 순환: 예견이 쟁점이고, 법원은 당좌예금의 확보책이 있었다고 볼 사정이 없다는 점에서 바로 성립을 인정했다. 예금이나 확보책 없이 발행했다는 사정을 예견으로 잇는 규칙이 없고, 제시기간과 지급거절 사유의 구절도 없다.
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

end VJK.Crim.BadCheck.Cases.C81Do1661
