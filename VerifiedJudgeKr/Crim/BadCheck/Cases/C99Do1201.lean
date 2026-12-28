import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1999-06-11 선고 99도1201 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1999-06-11_99도1201.md` (sha256 `11c32a0098cfd5f7…`).
문장 대장: `docs/badcheck2/ledger/99도1201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C99Do1201

namespace I1

/-!
## 쟁점 99도1201-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "위 보충권의 범위 내에서는 피고인이 부정수표단속법위반죄의 책임을 부담한다고 할 것이고"

**미증명** (no_facts): 판례내용에 제시기간 안의 제시, 지급거절 사유, 발행 당시의 예견을 말하는 구절이 없다. 범위 안의 금액에 책임을 진다는 것은 다툰 판단이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s8] 원문: "피고인이 공소외인에게 같은 범죄일람표(1) 순번 2. 기재 액면 금 35,290,000원으로 된 수표를 발행하면서 그 이자 상당액을 담보하기 위하여 금액란을 백지로 하여 교부한 수표" -/
  f2 : w.role = some .issuer
  /-- [s8] 원문: "금액란을 백지로 하여 교부한 수표인데" -/
  f3 : w.act = some .delivered
  /-- [s8] 원문: "금액란을 백지로 하여 교부한 수표인데" -/
  f4 : w.amountBlank = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    amountBlank := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C99Do1201
