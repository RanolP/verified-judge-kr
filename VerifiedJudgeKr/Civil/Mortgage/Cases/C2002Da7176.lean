import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2002-05-24 선고 2002다7176 (근저당권말소)

원문: precedent-kr `민사/대법원/대법원_2002-05-24_2002다7176.md` (sha256 `352a804e31416885…`).
문장 대장: `docs/mort360/ledger/2002다7176.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2002Da7176

namespace I1

/-!
## 쟁점 2002다7176-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "근저당권의 피담보채무의 확정 여부 및 확정시기 등에 관한 법리를 오해하여 그에 관한 심리를 다하지 아니한 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 해지로 피담보채무가 확정되었는지, 그 시기와 액수, 전액 대위변제 여부를 심리하지 않았다는 이유로 파기환송하였다. 1999. 12. 21. 자 3,000만 원을 원고가 변제하였다는 원심 인정은 배척되어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "채권최고액은 3,600만 원으로 된" -/
  f1 : w.maxAmount = some 36000000
  /-- [s8] 원문: "같은 해 8. 13. 소유권이전등기를 경료한 사실" -/
  f2 : w.party = some .acquirer
  /-- [s16] 원문: "근저당권의 존속기간이나 결산기를 정하지는 아니하되" -/
  f3 : w.termSet = some false
  /-- [s16] 원문: "도달한 날로부터 45일이 경과하면 해지의 효력이 발생하며 이 때 피담보채무가 확정된다고 약정" -/
  f4 : w.settleDays = some 45
  /-- [s16] 원문: "해지의 효력이 발생하며 이 때 피담보채무가 확정된다고 약정(위 계약 제1조 제4호)한 사실을 인정할 수 있으므로" -/
  f5 : w.settleAgreed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.debtAssumed = some false → LimitedToMax w := by
  exact fun h => Or.inr ⟨hf.f2, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    maxAmount := some 36000000
    party := some .acquirer
    termSet := some false
    settleDays := some 45
    settleAgreed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다7176-2 — 보정용

법원의 결론: 제364조의 제3취득자로서 소멸을 청구할 지위가 있다
[s23] 원문: "채무자의 지위로 바뀐 것으로 볼 수는 없다고 할 것이다"

**미증명** (rule_gap): 소유권 취득은 인정되나 다툰 점은 매매대금에서 최고액을 공제한 것이 채무인수인지이다. 공제만으로는 채무인수가 아니라는 법리가 규칙에 없고, debtAssumed = false를 전제로 두면 다툰 결론을 그대로 받는 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 해 8. 13. 소유권이전등기를 경료한 사실" -/
  f1 : w.party = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2002Da7176
