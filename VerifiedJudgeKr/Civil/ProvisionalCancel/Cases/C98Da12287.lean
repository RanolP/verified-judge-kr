import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1999-03-09 선고 98다12287 (가처분집행취소)

원문: precedent-kr `민사/대법원/대법원_1999-03-09_98다12287.md` (sha256 `d705b0b63340052f…`).
문장 대장: `docs/prov288/ledger/98다12287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C98Da12287

namespace I1

/-!
## 쟁점 98다12287-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s8] 원문: "그 보전의 필요성이 없어 더 이상 유지될 수 없는 사정변경이 생겼다"

이 판결이 스스로 세운 법리로 증명함: withdrawn_after_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "더 이상 유지될 수 없는 사정변경이 생겼다는 취지로 판시하였다" -/
  f1 : w.ground = some .changed
  /-- [s8] 원문: "위 신청외인 1을 상대로 패소판결을 받고 항소하였다가 항소심에서 소취하를 함으로써" -/
  f2 : w.circumstance = some .withdrawnAfterLoss

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp [CancelGround, Changed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .withdrawnAfterLoss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C98Da12287
