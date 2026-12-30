import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1963-09-12 선고 63다354 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1963-09-12_63다354.md` (sha256 `52fa85b1f93c7d80…`).
문장 대장: `docs/prov288/ledger/63다354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C63Da354

namespace I1

/-!
## 쟁점 63다354-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s10] 원문: "소위 사정변경이 있다고 할 것이고"

**미증명** (no_facts): 본안 패소가 확정됐다는 구절이 없어 lostFinal과 lostPending 가운데 어느 것인지 정할 수 없다. 확정됐더라도 ¬notYetAccrued(장래 권리가 아직 발생하지 않았다는 이유뿐인 패소가 아니라는 점)의 구절이 다수의견에 없고, 확정 전이면 reversalUnlikely의 구절이 없다. 반대의견(s14~s16)이 바로 장래의 기대권일 뿐이라고 다투었으므로 ¬notYetAccrued를 받으면 순환이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소위 사정변경이 있다고 할 것이고" -/
  f1 : w.ground = some .changed
  /-- [s9] 원문: "가처분의 본안소송에서 가처분을 신청한 사실이 실체적 이유로 패소한 경우에는" -/
  f2 : w.circumstance = some .lostFinal ∨ w.circumstance = some .lostPending
  /-- [s9] 원문: "가처분의 본안소송" -/
  f3 : w.measure = some .injunction

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.notYetAccrued → w.reversalUnlikely → CancelGround w := by
  intro h1 h2
  simp only [CancelGround, hf.f1]
  rcases hf.f2 with h | h
  · simp only [Changed, h]; exact h1
  · simp only [Changed, h]; exact h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostFinal
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C63Da354
