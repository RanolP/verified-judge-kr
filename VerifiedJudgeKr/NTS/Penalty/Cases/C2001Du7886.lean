import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2003-01-10 선고 2001두7886 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-01-10_2001두7886.md` (sha256 `4a5d6591362d5cca…`).
문장 대장: `docs/nts48/ledger/2001두7886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2001Du7886

namespace I2

/-!
## 쟁점 2001두7886-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s15] 원문: "원심의 위와 같은 인정 및 판단은 정당"

**미증명** (no_facts): 다툼: 비공식 자문의 응답을 믿고 신고하지 않은 것이 정당한 사유인가. 빠진 것: 세무공무원(당국)의 설명이 관계 법령에 어긋남이 명백하다는 판단 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 세무당국에 비공식적으로 자문을 한 결과 이 사건 출연의 경우 증여세 과세대상이 아니라는 응답을 받고" -/
  f1 : w.advisedByOfficial = true
  /-- [s14] 원문: "출연재산에 관하여 증여세 신고를 하지 아니함" -/
  f2 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    advisedByOfficial := true
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2001Du7886
