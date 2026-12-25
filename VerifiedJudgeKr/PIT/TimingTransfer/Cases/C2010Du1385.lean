import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2015-09-10 선고 2010두1385 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2010두1385.md` (sha256 `6d88ab56a84a208b…`).
문장 대장: `docs/pit39/ledger/2010두1385.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2010Du1385

namespace I4

/-!
## 쟁점 2010두1385-4 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (other): 대법원의 이유는 차액 상당 손해배상채권이 회수불능이어서 실현되지 않았다는 것이고, 이는 NotAttributed의 uncollectible 갈래 그 자체라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고 소유의 신세기통신 주식 중 30만 주를 대유리젠트증권" -/
  f1 : w.item = Item.capital
  /-- [s15] 원문: "1999년 귀속 양도소득세" -/
  f2 : w.year = some 1999
  /-- [s15] 원문: "각 증액하는 이 사건 처분" -/
  f3 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.capital
    year := some 1999
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.TimingTransfer.Cases.C2010Du1385
