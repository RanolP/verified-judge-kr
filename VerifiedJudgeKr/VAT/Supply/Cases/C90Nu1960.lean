import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-01-15 선고 90누1960 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-01-15_90누1960.md` (sha256 `de23aafbdc195709…`).
문장 대장: `docs/vat6/ledger/90누1960.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu1960

namespace I1

/-!
## 쟁점 90누1960-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s7] 원문: "위 소외회사의 사업폐지시 잔존재화로서 위 소외회사에 공급된 것으로 보아야"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1982. 2기분 매출액" -/
  f1 : w.business = some .otherTaxable
  /-- [s7] 원문: "같은 달 31. 폐업하였는데" -/
  f2 : w.closedOn = some 19821231
  /-- [s7] 원문: "같은 달 31. 폐업하였는데" -/
  f3 : w.date = 19821231
  /-- [s7] 원문: "위 소외 회사의 잔존재화의 일부인 트랙타와 트레일러가 1983.5.6. 및 5.24. 각 소외인에게 경락된 사실" -/
  f4 : w.heldAtClosure = some true
  /-- [s7] 원문: "트랙타와 트레일러" -/
  f5 : w.object = some .movable
  /-- [s7] 원문: "1983.5.6. 및 5.24. 각 소외인에게 경락된 사실" -/
  f6 : w.contractedOn = some 19830506

theorem holding (w : World) (hf : Findings w) : ClosureSupply w := by
  exact ⟨by simp [Goods, hf.f5], ⟨_, hf.f1⟩, ⟨_, hf.f2⟩, hf.f4, fun h => absurd h (by rw [hf.f3]; decide), by simp [CausedBeforeClosure, hf.f6, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    closedOn := some 19821231
    date := 19821231
    heldAtClosure := some true
    object := some .movable
    contractedOn := some 19830506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu1960
