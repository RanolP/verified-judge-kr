import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2003-12-26 선고 2001두7176 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-26_2001두7176.md` (sha256 `e1319ee22f33f00f…`).
문장 대장: `docs/pit39/ledger/2001두7176.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2001Du7176

namespace I1

/-!
## 쟁점 2001두7176-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (other): 다툼은 차임의 실현가능성이 전혀 없게 되었는지다. 약정 지급일만으로 처분을 지지하면 그 다툼을 쓰지 않고, "회수불능이 아니다"를 전제로 받으면 결론을 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "매월 말일에 월 800만 원씩의 차임을 지급받기로 약정" -/
  f1 : w.item = Item.rent
  /-- [s10] 원문: "1993. 12.부터 매월 말일에 월 800만 원씩의 차임을 지급받기로 약정" -/
  f2 : w.dueDate = some 19940131
  /-- [s17] 원문: "1993., 1994., 1995. 귀속분 부동산 임대소득" -/
  f3 : w.year = some 1994
  /-- [s10] 원문: "임대소득에 대한 권리가 확정되었다고 보고 이루어진 이 사건 처분" -/
  f4 : w.disp = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ref w 19940131 := by
  exact Ref.rent _ hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.rent
    dueDate := some 19940131
    year := some 1994
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2001Du7176
