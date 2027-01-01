import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1983-10-11 선고 82누515 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-10-11_82누515.md` (sha256 `c152cfd0b548a50b…`).
문장 대장: `docs/acq7/ledger/82누515.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C82Nu515

namespace I1

/-!
## 쟁점 82누515-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "원심의 위 사실인정과 법령의 해석 및 적용은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: taxable_trees
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "매수한 경기도 신도읍" -/
  f1 : w.cause = .sale
  /-- [s9] 원문: "매수한 경기도 신도읍" -/
  f2 : w.buyerParty
  /-- [s9] 원문: "그 자체가 밀집된 하나의 숲을 이루고있는 사실" -/
  f3 : w.denseStand = some true
  /-- [s9] 원문: "지상에 식재되어 있던 선향나무 외 27종, 도합 28,407본" -/
  f4 : w.treesSoldApart = some true

theorem holding (w : World) (hf : Findings w) : TaxableTrees w := by
  exact ⟨hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    buyerParty := True
    denseStand := some true
    treesSoldApart := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C82Nu515
