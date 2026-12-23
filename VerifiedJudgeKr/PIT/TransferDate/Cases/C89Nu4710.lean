import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1990-02-13 선고 89누4710 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누4710.md` (sha256 `2350e4ec7d778423…`).
문장 대장: `docs/pit98/ledger/89누4710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C89Nu4710

namespace I1

/-!
## 쟁점 89누4710-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s10] 원문: "그 대금청산 후로서 준공인가가 되어 이 사건 토지를 분양인도받은 날을 소득세법 제27조에 규정된 자산의 취득시기로 보아야 할 것이고, 위 등기원인일이나 등기접수일을 취득시기로 볼 것이 아니다"

**미증명** (no_facts): 법원은 대금청산(1975. 1. 10.) 뒤 매립준공인가(1975. 9. 26.)가 되어 분양인도받은 날을 취득시기로 보았다(목표로는 At w .completion). 그러나 (1) 취득시기 쟁점에서 조문 버전을 가르는 그 토지의 양도일(transferDate)이 판결문에 없어 NewAct도 OldAct도 정해지지 않고(양도일이 1982년 이전이면 구법의 미완성 자산 규정은 규칙에 옮겨져 있지도 않다), (2) 이 토지가 '완성 또는 확정되지 아니한 자산'이라는 법원의 판단 구절이 없다('공사 중이던 매립토지'라는 사실 구절뿐이어서 unfinished를 판단 전제로 받지 않았다). 처분이 전제한 취득시기(등기원인일 또는 등기접수일 가운데 어느 날로 보았는지)를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "자산의 취득시기로 보아야 할 것이고" -/
  f3 : w.acquisition = true
  /-- [s9] 원문: "이 사건 토지를 대금 4,700,000원에 매수하고" -/
  f4 : w.kind = .sale
  /-- [s9] 원문: "원고는 1974.12.31. 소외인 등 6명으로부터 공유수면매립면허를 받아 공사 중이던 매립토지의 일부인 이 사건 토지를 대금 4,700,000원에 매수하고" -/
  f5 : w.contract = some 19741231
  /-- [s9] 원문: "1975.1.10 잔대금 3,700,000원을 모두 지급한 후" -/
  f6 : w.paid = some 19750110
  /-- [s9] 원문: "1975.9.26. 매립준공인가가 되자" -/
  f7 : w.completion = some 19750926
  /-- [s9] 원문: "1978.5.6.자 동인 명의의 양도증을 작성해 받아 동일자 양여를 원인으로 한 소유권이전등기청구소송을 공동매립권자들을 상대로 제기하여 승소판결을 받아 소유권이전등기를 마쳤다" -/
  f8 : w.regCause = some 19780506

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquisition := true
    contract := some 19741231
    paid := some 19750110
    completion := some 19750926
    regCause := some 19780506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C89Nu4710
