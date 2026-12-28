import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2002-01-11 선고 2001다11659 (정리채권확정)

원문: precedent-kr `민사/대법원/대법원_2002-01-11_2001다11659.md` (sha256 `bbf0dc552b099f4d…`).
문장 대장: `docs/rehab152/ledger/2001다11659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2001Da11659

namespace I1

/-!
## 쟁점 2001다11659-1 — 보정용

법원의 결론: 추후 보완신고가 허용되지 않는다
[s8] 원문: "대위변제액과 정리채권 신고액과의 차액인 나머지 금 101,214,850원 부분에 대하여는 원고가 그 구상권을 행사할 수 없다고 판단한 조치는 정당하고"

**미증명** (no_facts): 규칙의 Barred126(채권자가 채권 전부로 참가하면 장래의 구상권자는 추완신고를 할 수 없다)이 이 판결의 법리를 담지만, 채권자가 개시 당시 채권 전부를 신고했다는 말은 일반 법리(s7)에만 있고 이 사건의 인정사실(s8)은 채권자의 신고액이 있었다는 것만 말한다. 또 Barred126은 제127조 제2항의 신고(Late153)만 막는다. 추완신고가 허용되지 않는다고 하려면 책임질 수 없는 사유로 늦은 신고(Late152), 이의 없는 일반조사나 특별조사(LateSettled), 신고를 기대할 수 없었던 구상권(Contingent)도 부정해야 하는데 이를 말하는 구절이 없다. 옛 회사정리법 사건이어서 DueProcess만 배제된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "회사정리법 제110조, 제127조 등에 관한 법리를 오해한 위법이 없다" -/
  f1 : w.act = .cra
  /-- [s8] 원문: "원고의 대위변제로 인하여 그 동일성을 가지고 원고에게 이전되었으므로" -/
  f2 : w.reimbursement = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    reimbursement := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2001Da11659
