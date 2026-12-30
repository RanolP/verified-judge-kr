import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2003-06-18 선고 2003마793 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2003-06-18_2003마793.md` (sha256 `0ff9da984ed680c6…`).
문장 대장: `docs/prov288/ledger/2003마793.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2003Ma793

namespace I1

/-!
## 쟁점 2003마793-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s8] 원문: "가압류명령을 취소한 제1심결정을 유지한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: proof_in_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "제소기간이 지난 2003. 1. 20.에 본안의 소를 제기하고, 가압류명령이 취소된 다음에 그에 불복하여 항고를 제기하면서 항고장에 본안의 소를 제기한 증명서류를 붙여서 제출하였다는 이유로 가압류명령을 취소한 제1심결정" -/
  f1 : w.ground = some .order
  /-- [s8] 원문: "피신청인이 2002. 12. 18. 결정이 송달된 날로부터 30일 이내에 본안의 소를 제기하여 이를 증명하는 서류를 제출하거나 이미 소를 제기하였으면 소송계속사실을 증명하는 서류를 제출하라는 내용의 제소명령을 송달받고" -/
  f2 : w.orderServed = some 20021218
  /-- [s8] 원문: "결정이 송달된 날로부터 30일 이내에" -/
  f3 : w.orderDays = some 30
  /-- [s8] 원문: "2003. 1. 20.에 본안의 소를 제기하고" -/
  f4 : w.suitOn = some 20030120
  /-- [s8] 원문: "제소기간이 지난 2003. 1. 20.에 본안의 소를 제기하고, 가압류명령이 취소된 다음에 그에 불복하여 항고를 제기하면서 항고장에 본안의 소를 제기한 증명서류를 붙여서 제출하였다" -/
  f5 : w.proofInTime = some false
  /-- [m1] 원문: "민사집행법 제287조" -/
  f6 : w.citedAct = some .execution

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  have hl : PastOrder w 20030120 := by simp only [PastOrder, hf.f2, hf.f3]; decide
  exact Or.inl ⟨⟨hf.f6, _, Or.inl hf.f2, by decide⟩, by simp [ValidOrder, hf.f3],
    Or.inr (Or.inr (Or.inl ⟨_, hf.f4, hl⟩)), Or.inr (Or.inl (Or.inr (Or.inl ⟨_, hf.f4, hl⟩)))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderServed := some 20021218
    orderDays := some 30
    suitOn := some 20030120
    proofInTime := some false
    citedAct := some .execution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2003Ma793
