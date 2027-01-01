import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 1992-11-10 선고 92누4116 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-11-10_92누4116.md` (sha256 `1096004f713fc952…`).
문장 대장: `docs/pit17/ledger/92누4116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C92Nu4116

namespace I1

/-!
## 쟁점 92누4116-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s10] 원문: "법인합병시의 의제배당소득금액 산정에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: actual_outlay_capital
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이익잉여금, 자본준비금 또는 재평가적립금을 자본전입하여 무상증자" -/
  f1 : w.bonusSource = some .capitalReserve
  /-- [s7] 원문: "1986. 12. 31. 소외 진흥요업 주식회사(이하 피합병회사라고 한다)를 흡수합병하면서" -/
  f2 : w.date = some 19861231

theorem holding (w : World) (hf : Findings w) : BonusExcluded w := by
  exact Or.inl ⟨hf.f1, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .capitalReserve
    date := some 19861231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누4116-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s10] 원문: "법인합병시의 의제배당소득금액 산정에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: actual_outlay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이익잉여금, 자본준비금 또는 재평가적립금을 자본전입하여 무상증자" -/
  f1 : w.bonusSource = some .revaluationUnspecified
  /-- [s7] 원문: "1986. 12. 31." -/
  f2 : w.date = some 19861231

theorem holding (w : World) (hf : Findings w) : BonusExcluded w := by
  exact Or.inr (Or.inl ⟨Or.inr ⟨hf.f1, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .revaluationUnspecified
    date := some 19861231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92누4116-3 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "그 무상주의 액면금액에 관한 한 이를 취득비용으로 인정하여야 한다는 원심의 판단결과는 정당하다"

이 판결이 스스로 세운 법리로 증명함: earned_bonus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 소유하던 구주인 위 무상주 중 이익준비금의 자본전입에 따라 취득한 무상주" -/
  f1 : w.bonusSource = some .earnedReserve
  /-- [s7] 원문: "원고도 구주 320,000주를 소유하고 있다가" -/
  f2 : w.holder = true
  /-- [s12] 원문: "이익준비금의 자본전입에 따라 취득한 무상주" -/
  f3 : w.bonusShares = true

theorem holding (w : World) (hf : Findings w) : BonusIncluded w := by
  exact ⟨hf.f1, .capitalization .earnedReserve hf.f2 rfl hf.f1 (Or.inl rfl) hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .earnedReserve
    holder := true
    bonusShares := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Dividend.Cases.C92Nu4116
