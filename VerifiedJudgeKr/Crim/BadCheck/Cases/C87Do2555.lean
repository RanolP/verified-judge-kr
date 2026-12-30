import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1988-08-09 선고 87도2555 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1988-08-09_87도2555.md` (sha256 `bac38e45cb842fa8…`).
문장 대장: `docs/badcheck2/ledger/87도2555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C87Do2555

namespace I1

/-!
## 쟁점 87도2555-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "여기에서 말하는 발행한 날로 안본 것은 옳고"

**미증명** (other): 법원은 발행한 날이 언제인지만 판단했고, 그것이 유무죄·면소 가운데 어떤 결론으로 이어지는지 판결문에 적혀 있지 않다. 발행일자를 고친 행위가 발행이 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s8] 원문: "당초 발행일인 1981.6.30. 만을 피고인이 위 채병률의 양해아래 1981.12.30.로 고쳤다" -/
  f2 : w.act = some .corrected

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Issued w := by
  simp [Issued, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .corrected }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C87Do2555
