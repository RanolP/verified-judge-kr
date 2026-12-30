import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1992-09-22 선고 92도1207 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1992-09-22_92도1207.md` (sha256 `774ef9670e5ff377…`).
문장 대장: `docs/badcheck2/ledger/92도1207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C92Do1207

namespace I1

/-!
## 쟁점 92도1207-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "심리를 미진하였거나 이유불비의 위법이 있다고 할 것이고"

**미증명** (court_undetermined): 제시되지 않으리라고 믿었는지와 그 믿음이 정당한지를 심리하라고 파기환송했다(s12, s16). 예견을 인정한 원심의 판단은 파기되어 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s11] 원문: "피고인은 위 B로부터 돈을 빌리고 그 채무를 담보하기 위하여 소위 견질용으로 이를 발행한 것이나" -/
  f2 : w.role = some .issuer
  /-- [s11] 원문: "소위 견질용으로 이를 발행한 것이나" -/
  f3 : w.act = some .delivered
  /-- [s11] 원문: "이 사건 수표상의 발행일은 1989.5.19.이고" -/
  f4 : w.faceDate = some (.on 19890519)
  /-- [s11] 원문: "제시일은 같은 해 5.20.이나" -/
  f5 : w.presentDate = some 19890520

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ PresentedInTime w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3, by simp [PresentedInTime, hf.f4, hf.f5, dayNum]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    faceDate := some (.on 19890519)
    presentDate := some 19890520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C92Do1207
