import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1984-04-24 선고 83누729 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누729.md` (sha256 `4e48ab8eb5163f7d…`).
문장 대장: `docs/pit98/ledger/83누729.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C83Nu729

namespace I2

/-!
## 쟁점 83누729-2 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "소득세법상 과세의 대상이 되는 토지의 양도는 원고가 위 문후식 등과 이 사건 토지에 관한 매매계약을 체결하고 계약금 이외의 대가 즉 위 잔대금 금 30,000,000원이 수수된 1981.7.11에 이루어졌다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: no_middle_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소득세법상 과세의 대상이 되는 토지의 양도는" -/
  f1 : w.acquisition = false
  /-- [s12] 원문: "이 사건 토지를 금 53,000,000원에 매매함에 있어" -/
  f2 : w.kind = .sale
  /-- [s12] 원문: "1980.2.18 소외 문후식 외 2인과의 사이에 이 사건 토지를 금 53,000,000원에 매매함에 있어" -/
  f3 : w.contract = some 19800218
  /-- [s12] 원문: "1981.7.11 원고에게 잔대금 금 30,000,000원을 지급하여" -/
  f4 : w.firstPart = some 19810711
  /-- [s12] 원문: "1981.7.11 원고에게 잔대금 금 30,000,000원을 지급하여" -/
  f5 : w.paid = some 19810711
  /-- [s12] 원문: "같은날 위 문후식 등 앞으로 중간생략의 소유권이전등기를 함과 동시에" -/
  f6 : w.reg = some 19800220
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none

theorem holding (w : World) (hf : Findings w) : Timing w .firstPart 19810711 := by
  exact .oldFirstPart 19810711 (Or.inr (Or.inr (Or.inl ⟨hf.f1, by decide⟩))) hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contract := some 19800218
    firstPart := some 19810711
    paid := some 19810711
    reg := some 19800220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C83Nu729
