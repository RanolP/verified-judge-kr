import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1999-03-09 선고 98다61913 (보험금)

원문: precedent-kr `민사/대법원/대법원_1999-03-09_98다61913.md` (sha256 `9c4f13e597100e53…`).
문장 대장: `docs/broker33/ledger/98다61913.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C98Da61913

namespace I1

/-!
## 쟁점 98다61913-1 — hold-out(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s9] 원문: "이 사건 소제기 전에 소멸시효가 완성된 것으로 보인다"

**미증명** (no_facts): 소를 제기한 날이 판결문에 없다. 또 이 판결은 협회의 공제가 아니라 보증보험에 관한 것이고, 시효가 사고 발생 때(1994. 7. 20.)부터 진행한다고 했는데 규칙은 사고를 알았거나 알 수 있었던 날을 요구한다. 그 날에 관한 원심의 판단은 파기되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고에게 손해가 발생한 1994. 7. 20." -/
  f1 : w.accidentDate = some 19940720

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 19940720 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C98Da61913
