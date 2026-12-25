import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2010-01-14 선고 2009두11874 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2009두11874.md` (sha256 `5faecae682da184f…`).
문장 대장: `docs/pit39/ledger/2009두11874.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2009Du11874

namespace I1

/-!
## 쟁점 2009두11874-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (other): 다툼은 임료의 실현가능성이 전혀 없게 되었는지다. 약정 지급일만으로 지지하면 그 다툼을 쓰지 않고, "회수불능이 아니다"를 전제로 받으면 결론을 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "월 임료는 매월 25일에 지급받기로 약정" -/
  f1 : w.item = Item.rent
  /-- [s13] 원문: "2005. 10.부터 매월 25일에 월 1,596,810원씩의 임료를 지급받기로 약정" -/
  f2 : w.dueDate = some 20060125
  /-- [s10] 원문: "2006년 귀속 종합소득세 2,877,890원을 부과·고지" -/
  f3 : w.year = some 2006
  /-- [s10] 원문: "2006년 귀속 종합소득세 2,877,890원을 부과·고지" -/
  f4 : w.disp = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ref w 20060125 := by
  exact Ref.rent _ hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.rent
    dueDate := some 20060125
    year := some 2006
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2009Du11874
