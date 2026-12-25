import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2009-12-10 선고 2007두19683 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-10_2007두19683.md` (sha256 `b017d8b5f2d3144a…`).
문장 대장: `docs/cit40/ledger/2007두19683.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2007Du19683

namespace I1

/-!
## 쟁점 2007두19683-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s11] 원문: "피고의 상고이유의 주장은 이유 있다"

**미증명** (rule_gap): 자산·부채 평가손익은 상환·처분 때 실현된다는 구법 제42조① 규칙이 없다. 사업연도의 기간도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 이를 거부한 사실" -/
  f1 : w.disp = true
  /-- [s9] 원문: "채무를 모두 정산한 다음" -/
  f2 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2007Du19683
