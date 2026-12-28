import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-08-25 선고 81도1596 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1981-08-25_81도1596.md` (sha256 `729c018d0baeae40…`).
문장 대장: `docs/badcheck2/ledger/81도1596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C81Do1596

namespace I1

/-!
## 쟁점 81도1596-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s23] 원문: "고의를 인정할 만한 다른 증거가 없다고 하여 무죄를 선고한 원심판결은 정당하고"

**미증명** (no_facts): 순환: 고의가 쟁점이고, 고의가 없다는 말은 법원의 결론뿐이다. 명의를 모용당했다는 값(impersonated)은 있으나, "부지중"은 부도의 발생을 꾸미는 말이고 피고인 2가 전에 자기 명의의 사용을 허락한 사정(s20)이 있어, 이 수표가 피고인 모르게 발행되었다고 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조" -/
  f1 : w.charge = .illegal ∨ w.charge = .dishonor ∨ w.charge = .negligent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C81Do1596
