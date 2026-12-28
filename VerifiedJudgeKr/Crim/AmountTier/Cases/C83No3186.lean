import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1984-02-21 선고 83노3186 (조세범처벌법위반등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1984-02-21_83노3186.md` (sha256 `357a0f589d012468…`).
문장 대장: `docs/agg3/ledger/83노3186.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C83No3186

namespace I1

/-!
## 쟁점 83노3186-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s45] 원문: "특가법 제8조 제1항 제1호"

**미증명** (no_facts): 범죄사실을 원심판결에서 그대로 인용해 포탈세액, 세목·과세기간, 기수일, 행위 연도를 말하는 구절이 하나도 없다. 
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "특가법 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s46] 원문: "조세범처벌법 제9조 제1항 제3호" -/
  f2 : w.base = some .taxEvasion
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원심이 판시한 피고인들의 범죄사실은 이를 인정하기에 충분하고" -/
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
## 쟁점 83노3186-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s49] 원문: "특가법 제8조 제1항 제2호"

**미증명** (no_facts): 범죄사실을 원심판결에서 그대로 인용해 포탈세액, 세목·과세기간, 기수일, 행위 연도를 말하는 구절이 하나도 없다. 
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "특가법 제8조 제1항 제2호" -/
  f1 : w.law = .tax
  /-- [s50] 원문: "조세범처벌법 제9조 제1항 제3호" -/
  f2 : w.base = some .taxEvasion
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원심이 판시한 피고인들의 범죄사실은 이를 인정하기에 충분하고" -/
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

end I2

end VJK.Crim.AmountTier.Cases.C83No3186
