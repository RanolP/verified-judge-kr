import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1992-03-10 선고 91누7439 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-10_91누7439.md` (sha256 `c19bf2865e37a07e…`).
문장 대장: `docs/pit98/ledger/91누7439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C91Nu7439

namespace I2

/-!
## 쟁점 91누7439-2 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "원고가 이 사건 토지를 양도함으로써 발생하는 양도소득은 그 확정시기가 도래하지 아니하여 소득세법상의 자산의 양도가 있었던 것으로 볼 수가 없다고 판단하였는바, 기록과 관계법령에 비추어 볼 때 원심의 사실인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: scope_unfixed, scope_unfixed_reg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "소득세법상의 자산의 양도가 있었던 것으로 볼 수가 없다" -/
  f3 : w.acquisition = false
  /-- [s12] 원문: "100평 혹은 200평씩 가분할하여 각 매도하고" -/
  f4 : w.kind = .sale
  /-- [s12] 원문: "1987.11.6. 판시와 같은 지분에 대한 각 소유권이전등기를 경료한 사실" -/
  f5 : w.reg = some 19871106
  /-- [s12] 원문: "매매목적물의 범위를 확정하여 다시 분할하고 그에 따라 대금을 정산하기로 하며" -/
  f6 : w.scopeLater = true
  /-- [s12] 원문: "이후 사정변경으로 형질변경이 불가능하게 되어 작업을 하지 못한 사실" -/
  f7 : w.scopeFixed = some false
  /-- [s12] 원문: "잔금은 역시 지급받지 못하고 있는 사실" -/
  f8 : w.balancePaid = some false

theorem holding (w : World) (hf : Findings w) : NotArrived w := by
  exact ⟨hf.f3, hf.f6, hf.f7, hf.f8, 19871106, hf.f5, newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := .sale
    reg := some 19871106
    scopeLater := true
    scopeFixed := some false
    balancePaid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C91Nu7439
