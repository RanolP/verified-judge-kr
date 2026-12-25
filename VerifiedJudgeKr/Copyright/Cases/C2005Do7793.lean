import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-02-09 선고 2005도7793 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2006-02-09_2005도7793.md` (sha256 `99e60cf7a2a7133f…`).
문장 대장: `docs/copyright/ledger/2005도7793.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Do7793

namespace I1

/-!
## 쟁점 2005도7793-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s26] 원문: "원심의 사실인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼은 정당한 범위·공정한 관행의 인용(구법 제25조)이다. [s7]의 법리는 목적·성질·분량·방법·수요 대체 등을 종합하는 것이어서 원자 사실에서 결론을 끌어내는 규칙이 없고, 결론 판단은 전제로 받지 않는다. [s23]의 가정적 고의 판단은 부가 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "개인 홈페이지에서 이미 공표된 것인 점" -/
  f1 : w.publishedAlready
  /-- [s17] 원문: "원본에 비해 훨씬 작은 가로 3㎝" -/
  f2 : w.reducedThumbnail
  /-- [s20] 원문: "홈페이지로 끌어들이게 되는 만큼" -/
  f3 : w.linkedToSource
  /-- [s25] 원문: "사진작품을 이미지검색의 이미지로 사용" -/
  f4 : w.postedOnline

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publishedAlready := True
    reducedThumbnail := True
    linkedToSource := True
    postedOnline := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2005Do7793
