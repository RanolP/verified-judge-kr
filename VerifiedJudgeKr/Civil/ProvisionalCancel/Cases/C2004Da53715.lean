import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2004-12-24 선고 2004다53715 (사정변경에의한가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_2004-12-24_2004다53715.md` (sha256 `f3c034a57a120e72…`).
문장 대장: `docs/prov288/ledger/2004다53715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2004Da53715

namespace I1

/-!
## 쟁점 2004다53715-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "더 이상 이를 유지할 필요가 없는 사정변경이 생겼다고 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: lost_final
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 가압류결정 중 신청인 및 선정자 1, 선정자 2, 선정자 3, 선정자 4, 선정자 5에 대한 부분을 취소할 수 있는 사정변경이 없다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s10] 원문: "이 사건 가압류의 본안소송인 부산고등법원 2003나10193호 사건의 판결은 2004. 10. 1. 확정됨으로써, 피신청인들이 이 사건 가압류신청을 할 당시 내세웠던 신청인 및 선정자들에 대한 자신들의 손해배상채권은 존재하지 아니함이 확정된 사실" -/
  f2 : w.circumstance = some .lostFinal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "자신들의 손해배상채권은 존재하지 아니함이 확정된 사실" -/
  a1 : ¬ w.notYetAccrued

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostFinal
    notYetAccrued := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2004Da53715
