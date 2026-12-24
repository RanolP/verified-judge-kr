import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-04-14 선고 2004도207 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2006-04-14_2004도207.md` (sha256 `f813895f2b3f8294…`).
문장 대장: `docs/defamation/ledger/2004도207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do207

namespace I1

/-!
## 쟁점 2004도207-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍되고 거기에 상고이유 제1점에서 주장하는 바와 같은, 채증법칙을 위배하여 사실을 오인한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 증명 부족이라는 판단 하나로 닫힌다. 책자의 유통성을 말하지 않아 수단 사실로 제309조를 배척할 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 책자" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "허위라고 단정할 증거가 없고" -/
  a1 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    falsityProven := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도207-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "원심이 그 판시와 같은 사정을 들어 피고인에게 원심 판시의 이 사건 종교단체를 비방할 목적이 있었다고 보기 어렵다고 판단한 것은, 앞서 본 법리와 기록에 비추어 정당하고, 거기에 상고이유 제2점의 주장과 같은, 출판물에 의한 명예훼손죄의 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적이 다툼이고 그 이름 그대로의 판단만 있다. 원심의 사정은 판결문에 적혀 있지 않다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "비방할 목적이 있었다고 보기 어렵다" -/
  a1 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    slanderPurpose := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do207
