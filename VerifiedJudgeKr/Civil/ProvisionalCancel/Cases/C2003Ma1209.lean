import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2003-08-22 선고 2003마1209 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_2003-08-22_2003마1209.md` (sha256 `7ee47d8c383d39b5…`).
문장 대장: `docs/prov288/ledger/2003마1209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2003Ma1209

namespace I1

/-!
## 쟁점 2003마1209-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s9] 원문: "민사집행법 제287조 제3항의 규정에 의하여 이 사건 가처분을 취소하여야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: order_counsel_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피신청인이 이 사건 제소명령에서 지정된 기간 내에 소를 제기하고 그 사실을 증명하는 서류를 제출하지 아니한 이상" -/
  f1 : w.proofInTime = some false
  /-- [s9] 원문: "채권자(이 사건의 피신청인)의 소송위임을 받은 법무법인 겨레에 대하여 한 이 사건 제소명령 결정의 송달" -/
  f2 : w.orderServedTo = some .applicationCounsel

theorem holding (w : World) (hf : Findings w) : ServiceValid w ∧ ProofMissed w := by
  exact ⟨Or.inr hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    proofInTime := some false
    orderServedTo := some .applicationCounsel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2003Ma1209
