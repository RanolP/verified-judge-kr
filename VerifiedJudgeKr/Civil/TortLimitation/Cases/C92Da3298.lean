import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1993-08-24 선고 92다3298 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1993-08-24_92다3298.md` (sha256 `a7f3ffb028f37be1…`).
문장 대장: `docs/tort766/ledger/92다3298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da3298

namespace I2

/-!
## 쟁점 92다3298-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "원고들의 이 사건 손해배상채권의 소멸시효기간은 위 일실급료나 일실퇴직금을 지급할 날로부터 진행된다 할 것이다"

**미증명** (no_facts): 판결문에 해임발령일, 일실급료·일실퇴직금을 지급할 날, 소 제기일이 하나도 적혀 있지 않다. 안 날은 '일실급료나 일실퇴직금을 지급할 날'이라고만 판단되어 날짜로 옮길 수 없고 w.claimDate를 옮길 구절도 없다. 신의칙에 어긋나지 않는다는 판단(s12)은 시효 항변에 관한 것인지 구절만으로는 분명하지 않아 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 불법행위로 인한 손해발생사실은 그 일실급료나 일실퇴직금을 지급할 날에 알았다고 할 것이므로 원고들의 이 사건 손해배상채권" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C92Da3298
