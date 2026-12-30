import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1994-05-27 선고 93후1759 (거절사정)

원문: precedent-kr `특허/대법원/대법원_1994-05-27_93후1759.md` (sha256 `af573f780e3a4d01…`).
문장 대장: `docs/design33/ledger/93후1759.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C93Hu1759

namespace I1

/-!
## 쟁점 93후1759-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s15] 원문: "본원의장은 의장법 제16조 제1항의 규정에 의하여 등록을 받을 수 없다"

**미증명** (vocab_gap): 순환: 선출원에 걸린다는 결론은 두 의장이 유사하다는 평가(similar)를 받아야 선다. 유사 여부는 상고이유 제2점에서 다투었다. 판결문에 두 의장의 출원일도 없어 출원일로 갈리는 규칙(Covered, 2007. 7. 1. 전 출원)도 바로 서지 않는다. 그래서 인용의장이 2007. 7. 1. 전에 출원되었다면 지위를 잃지 않는다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "본원의장을 출원하기 전에 인용의장에 대하여 거절사정이 확정된 경우" -/
  f1 : ∃ f e, w.filed = some f ∧ w.earlierFiled = some e ∧ e < f
  /-- [s12] 원문: "인용의장에 대하여 거절사정이 확정된 경우" -/
  f2 : w.earlierStatus = some .refused
  /-- [s11] 원문: "위와 같은 예외적인 경우에는 해당하지 않는 것임이 명백하므로" -/
  f3 : w.earlierNonEntitled = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EarlierDay w ∧ ∀ e, w.earlierFiled = some e → e < 20070701 → EarlierStands w := by
  obtain ⟨f, e, h1, h2, h3⟩ := hf.f1
  refine ⟨⟨f, e, h1, h2, h3, ?_⟩, ?_⟩
  · intro p hp
    simp [hf.f4] at hp
  · intro e' he hlt
    refine ⟨by simp [hf.f3], e', he, ?_⟩
    simpa [hf.f2] using hlt

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 2
    earlierFiled := some 1
    earlierStatus := some .refused
    earlierNonEntitled := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C93Hu1759
