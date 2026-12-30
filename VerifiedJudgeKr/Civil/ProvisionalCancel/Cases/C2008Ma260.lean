import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2008-07-10 선고 2008마260 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2008-07-10_2008마260.md` (sha256 `be4109c015a92f6d…`).
문장 대장: `docs/prov288/ledger/2008마260.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ma260

namespace I1

/-!
## 쟁점 2008마260-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s13] 원문: "그 부분 가압류결정을 취소한 제1심결정을 유지한 것은"

이 판결이 스스로 세운 법리로 증명함: partial_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 청구 취지의 확장 부분에 대해서는 제소명령을 이행하지 아니한 것으로 보아야 한다는 이유로 그 부분 가압류결정을 취소한 제1심결정" -/
  f1 : w.ground = some .order
  /-- [s13] 원문: "피신청인이 2006. 12. 7. 결정이 송달된 날부터 20일 이내에 본안의 소를 제기하여 이를 증명하는 서류를 제출하라는 내용의 제소명령을 송달받고" -/
  f2 : w.orderServed = some 20061207
  /-- [s13] 원문: "결정이 송달된 날부터 20일 이내에" -/
  f3 : w.orderDays = some 20
  /-- [s13] 원문: "2007. 12. 7.에 비로소 위 본안의 소의 청구 취지를 14,372,736,433원으로 확장하는 청구취지확장신청서를 제출한 이상" -/
  f4 : w.suitOn = some 20071207
  /-- [s13] 원문: "그 부분 가압류결정" -/
  f5 : w.measure = some .attachment
  /-- [m1] 원문: "민사집행법 제287조" -/
  f6 : w.citedAct = some .execution

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  have hl : PastOrder w 20071207 := by simp only [PastOrder, hf.f2, hf.f3]; decide
  exact Or.inl ⟨⟨hf.f6, _, Or.inl hf.f2, by decide⟩, by simp [ValidOrder, hf.f3],
    Or.inr (Or.inr (Or.inl ⟨_, hf.f4, hl⟩)), Or.inr (Or.inl (Or.inr (Or.inl ⟨_, hf.f4, hl⟩)))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderServed := some 20061207
    orderDays := some 20
    suitOn := some 20071207
    measure := some .attachment
    citedAct := some .execution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2008Ma260
