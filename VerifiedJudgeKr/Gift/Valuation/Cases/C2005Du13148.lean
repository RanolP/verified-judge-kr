import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-06-15 선고 2005두13148 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-15_2005두13148.md` (sha256 `e840dbdad1eb929e…`).
문장 대장: `docs/inh60/ledger/2005두13148.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du13148

namespace I2

/-!
## 쟁점 2005두13148-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s38] 원문: "이 사건 처분은 그 산정방법에 잘못이 있으나 정당한 상속세과세가액의 범위내에서 이루어진 것으로서 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 피고의 산정방법에 잘못이 있지만 제1심이 법령대로 다시 산정한 가액으로 보아도 처분이 정당한 상속세과세가액 범위 안이어서 적법하다고 했다. 규칙의 Lawful w는 과세관청이 보충적 평가방법을 법령대로 적용했을 것(w.suppApplied)을 요구하고, '산정방법에 잘못이 있어도 정당한 세액 범위 안이면 처분은 적법하다'는 법리를 담고 있지 않다. 판결문은 피고가 쓴 평가방법이 보충적 평가방법인지도 말하지 않아 w.method를 전제로 두지 못했다(전제로 두면 규칙은 ¬ Lawful w를 낸다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "상속세 및 증여세법 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s32] 원문: "상속개시일인 1997. 3. 9." -/
  f2 : w.cause = .inheritance ∧ w.baseDate = 19970309
  /-- [s17] 원문: "이 사건 건물 내부의 이 사건 시설물" -/
  f3 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "상속개시 당시까지 이 사건 시설물이 처분된 일이 없고 별도로 감정가격도 존재하지 아니한 이 사건에 있어서" -/
  a1 : ∀ e, e ∈ w.evidence → ¬ MarketValue w e
  /-- [s38] 원문: "이 사건 처분은 그 산정방법에 잘못이 있으나" -/
  a2 : ¬ w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 19970309
    asset := .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨rfl, rfl⟩, rfl⟩, ⟨?_, ?_⟩⟩
  · intro e he
    cases he
  · intro h
    exact h

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2005Du13148
