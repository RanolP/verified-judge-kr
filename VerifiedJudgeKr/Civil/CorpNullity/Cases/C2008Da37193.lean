import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-07-22 선고 2008다37193 (분할합병무효등)

원문: precedent-kr `민사/대법원/대법원_2010-07-22_2008다37193.md` (sha256 `74a67f50d724a64e…`).
문장 대장: `docs/corpnull429/ledger/2008다37193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2008Da37193

namespace I1

/-!
## 쟁점 2008다37193-1 — 보정용

법원의 결론: 원고적격이 없다
[s20] 원문: "이 사건 분할합병무효의 소를 제기할 원고적격이 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 원고 1이 주식을 모두 넘겼다는 사실은 인정되었으나, 주주명부에서도 빠졌는지를 판결문이 말하지 않는다. 양수인이 명의개서를 요청했고 회사가 응하지 않았다고만 적혀 있다(s17). 2015다248342 뒤의 법리로는 주주명부에 남아 있는 사람이 회사에 대하여 주주권을 행사하므로, 명부에 없다면 적격이 없다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고들의 법인등기부에 이 사건 분할합병에 관한 등기가 경료되었고" -/
  f1 : w.act = some .split
  /-- [s20] 원문: "원고 1이 원고 세이브존에 이 사건 주식을 양도하여 더 이상 피고 이랜드의 주주가 아니므로" -/
  f2 : w.plaintiff = some .formerShareholder
  /-- [s20] 원문: "분할합병무효의 소를 제기할" -/
  f3 : w.form = some .nullity

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.form = some .nullity ∧ (w.onRegister = some false → ¬ Standing w) := by
  have _ := hf.f1
  exact ⟨hf.f3, fun h => not_standing_of_former w hf.f2 h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .split
    plaintiff := some .formerShareholder
    form := some .nullity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008다37193-2 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s17] 원문: "원고 세이브존의 이 사건 분할합병무효청구를 기각한 원심의 결론은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 순환: 소집통지 누락과 주식매수청구권 행사 기회 상실이라는 흠이 있는데도 제반 사정을 참작해 청구를 기각할 것인지(제189조의 재량기각)가 바로 다툰 점이다. 규칙의 discretion은 그 결론에 대한 평가 술어라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고들의 법인등기부에 이 사건 분할합병에 관한 등기가 경료되었고" -/
  f1 : w.act = some .split
  /-- [s16] 원문: "2005. 12. 30. 피고들의 법인등기부에 이 사건 분할합병에 관한 등기가 경료되었고" -/
  f2 : w.actOn = some 20051230

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .split
    actOn := some 20051230 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2008Da37193
