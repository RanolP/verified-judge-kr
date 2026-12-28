import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구고등법원 1988-08-20 선고 88노288 (특정경제범죄가중처벌등에관한법률위반(사기)등)

원문: precedent-kr `형사/하급심/대구고등법원_1988-08-20_88노288.md` (sha256 `cee8e55b8ea392ef…`).
문장 대장: `docs/agg3/ledger/88노288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C88No288

namespace I1

/-!
## 쟁점 88노288-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s52] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제2호"

**미증명** (no_facts): 범죄사실을 원심판결에서 그대로 인용해 환급세액의 합계, 환급일, 과세기간을 말하는 법원의 구절이 없다. 총액 35,681,000원은 항소이유를 소개한 s16에만 있고, s46은 한 항목의 오기를 고친 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s53] 원문: "조세범처벌법 제9조 제1항 제3호" -/
  f2 : w.base = some .taxEvasion
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원심이 판시한 피고인의 특가법위반(조세) 범죄사실은 모두 인정이 되고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88노288-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s49] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제3호"

**미증명** (no_facts): 범죄사실을 원심판결에서 그대로 인용해 대출금의 액수와 대출일을 말하는 법원의 구절이 없다. 530,000,000원은 항소이유를 소개한 s12에만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제3호" -/
  f1 : w.law = .property
  /-- [s50] 원문: "형법 제347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "원심이 판시한 피고인의 특경가법위반 범죄사실은 모두 인정이 되며" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C88No288
