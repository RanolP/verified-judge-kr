import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1983-07-12 선고 83누78 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-12_83누78.md` (sha256 `5058dc8a0e59f1f0…`).
문장 대장: `docs/pit98/ledger/83누78.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C83Nu78

namespace I1

/-!
## 쟁점 83누78-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s11] 원문: "계약금 이외의 금원인 잔금의 지급일을 그 양도시기로 보아야 한다고 판시한 조치는 정당하고"

**미증명** (no_facts): 법원은 중도금 지급약정이 없는 계약에서는 구 법 제27조의 '계약금 이외의 대가의 일부를 영수한 날'이 잔금 지급일이라고 보았으나(목표로는 At w .firstPart), 판결문에 계약일·잔금 지급일(영수일) 등 날짜가 하나도 없어 firstPart를 옮길 수 없고, 구법 체계(1982. 12. 31. 이전 양도분)를 정할 후보일도 없다. 처분이 전제한 시기(피고가 본 양도일)를 말하는 구절도 없다(계약일부터 30일이 되는 날이라는 것은 상고이유의 주장일 뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "잔금의 지급일을 그 양도시기로 보아야 한다" -/
  f3 : w.acquisition = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C83Nu78
