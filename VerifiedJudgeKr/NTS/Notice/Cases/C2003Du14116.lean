import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2005-01-13 선고 2003두14116 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-13_2003두14116.md` (sha256 `a32e6eca9457fa05…`).
문장 대장: `docs/ntc9/ledger/2003두14116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2003Du14116

namespace I1

/-!
## 쟁점 2003두14116-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s9] 원문: "감액경정결정의 통지에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (rule_gap): 당초 처분의 고지가 적법하면 감액경정 통지는 "납세고지서"라는 제목이 아니어도 된다는 판단과, 징수결정 즉시 발부 규정(국세징수법 제10조 제2호)이 훈시규정이라는 해석이 쟁점이다. 일반 법리로 적혀 있지 않아 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997. 및 1998. 귀속 종합소득세를 고지함에 있어서" -/
  f1 : w.tax = some .income

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2003Du14116
