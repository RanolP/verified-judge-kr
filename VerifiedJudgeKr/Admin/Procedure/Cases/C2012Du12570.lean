import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-09-04 선고 2012두12570 (과징금부과처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-09-04_2012두12570.md` (sha256 `272b4fc444e3ead7…`).
문장 대장: `docs/admproc21/ledger/2012두12570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du12570

namespace I1

/-!
## 쟁점 2012두12570-1 — 검증용(사후 검증)

법원의 결론: 사전통지(제21조) 절차를 어기지 않았다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 순환: 사전통지가 있었다는 사실은 있으나 그 통지에 흠이 있는지가 다툼이어서 ¬ w.noticeFlaw를 받지 않는다. 어떤 흠이 주장되었는지, 통지일과 의견제출기한이 언제인지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 처분의 사전통지서에 이미 과징금 산정의 산출근거가 대략적으로 제시되어 있었던 점" -/
  f1 : w.act = .moneyOrder
  /-- [s12] 원문: "과징금 부과의 근거 법령이 구체적으로 기재되지는 않았으나 ‘증권거래법" -/
  f2 : w.subject = .general
  /-- [s9] 원문: "원고가 피고로부터 이 사건 처분의 사전통지를 받음" -/
  f3 : w.noticed = true
  /-- [s9] 원문: "변명과 유리한 자료를 제출할 기회를 충분히 부여받았다" -/
  f4 : w.opinionChance = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    noticed := true
    opinionChance := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두12570-2 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s13] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 순환: 법원은 처분서에 근거 법령이 위반사유별로 구체적으로 기재되지는 않았다고 보면서, 원고가 근거와 이유를 충분히 예상할 수 있었다는 이유로 적법하다고 했다. 그 결론인 w.knowable은 받지 않는다. 처분서에 '제206조의11' 등이 적혀 있었으나 그 기재가 충분한지가 바로 다툼이므로 w.docLaw = true로도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 처분의 사전통지서에 이미 과징금 산정의 산출근거가 대략적으로 제시되어 있었던 점" -/
  f1 : w.act = .moneyOrder
  /-- [s12] 원문: "과징금 부과의 근거 법령이 구체적으로 기재되지는 않았으나 ‘증권거래법" -/
  f2 : w.subject = .general
  /-- [s12] 원문: "이 사건 처분통지서에는 처분의 근거가 되는 3가지 위반사유에 대하여 별지를 통해 매우 구체적으로 적시하고 있고" -/
  f3 : w.docFacts = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.docLaw = true ∨ w.docFacts = true ∨ w.toldBefore = true := by
  exact Or.inr (Or.inl hf.f3)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    docFacts := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2012Du12570
