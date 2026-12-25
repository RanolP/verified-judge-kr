import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2013-09-13 선고 2013두6718 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-13_2013두6718.md` (sha256 `aa554bfaa6a0ebcb…`).
문장 대장: `docs/pit39/ledger/2013두6718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2013Du6718

namespace I2

/-!
## 쟁점 2013두6718-2 — 이전 시험(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 처분 당시 전부 회수불능이 객관적으로 명백하다고 "볼 여지가 많다"며 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "7억 원, 2005. 10. 4. 5억 원" -/
  f1 : w.item = Item.loanInterest
  /-- [s14] 원문: "종합소득세를 부과하는 이 사건 각 처분" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.loanInterest
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2013Du6718
