import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2011-04-14 선고 2008두6813 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-14_2008두6813.md` (sha256 `0e073cea94b448a7…`).
문장 대장: `docs/gift38/ledger/2008두6813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2008Du6813

namespace I1

/-!
## 쟁점 2008두6813-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "특정법인에 해당한다고 할 것"

이 판결이 스스로 세운 법리로 증명함: year_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "비록 그 전까지는 이월결손금이 없었지만" -/
  f1 : w.carriedLoss = some false
  /-- [s11] 원문: "1,886,316,736원의 결손금이 발생" -/
  f2 : w.yearLoss = true
  /-- [s11] 원문: "2003. 12. 29. 오성제지에게" -/
  f3 : w.giftDate = some 20031229
  /-- [s11] 원문: "법 제41조 제1항 등의 규정에 따라" -/
  f4 : w.basis = some .specificCorp

theorem holding (w : World) (hf : Findings w) : w.lossUntilGift = some true → SpecificLossCorp w := by
  intro hl
  refine ⟨hf.f4, 20031229, hf.f3, by decide, ?_⟩
  rw [if_pos (by decide)]
  exact Or.inl (Or.inr ⟨hf.f2, hl⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    carriedLoss := some false
    yearLoss := true
    giftDate := some 20031229
    basis := some .specificCorp }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2008Du6813
