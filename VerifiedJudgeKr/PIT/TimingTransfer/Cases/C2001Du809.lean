import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2002-07-09 선고 2001두809 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-09_2001두809.md` (sha256 `2b81965c32032544…`).
문장 대장: `docs/pit39/ledger/2001두809.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2001Du809

namespace I1

/-!
## 쟁점 2001두809-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 용역이 완료되지 않았고(사건 계속 중) 가집행 가지급금은 잠정적이어서 그 과세기간의 소득이 아니라는 규칙이 없다. 완료일이 아직 없어 NotAttributed를 보일 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 소송사건을 "제1심판결 확정시까지" 수임하여 대리" -/
  f1 : w.item = Item.personal
  /-- [s9] 원문: "확정적인 사업소득으로 인정하여 소득세를 부과한" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.personal
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2001Du809
