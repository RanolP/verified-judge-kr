import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2003-06-24 선고 2003다18005 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2003-06-24_2003다18005.md` (sha256 `7c218dff46a253e7…`).
문장 대장: `docs/prov288/ledger/2003다18005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2003Da18005

namespace I1

/-!
## 쟁점 2003다18005-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s12] 원문: "이 사건 확정 판결이 존재하는 것만으로 이 사건 가압류를 취소할 사정의 변경이 있었다고 보아서는 아니 될 것"

이 판결이 스스로 세운 법리로 증명함: future_claim_reason
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피신청인 패소 판결의 확정은 이 사건 가압류를 취소할 사정의 변경에 해당한다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s10] 원문: "이 사건 부동산의 소유권이전의무가 이행불능 상태에 빠질 경우에 발생할 매매 계약금 반환 및 위약금 지급 청구권을 피보전권리로 삼아 이 사건 가압류를 신청한 사실" -/
  f2 : w.securedOnEvent = true
  /-- [s10] 원문: "이 사건 확정 판결이 이 사건 매매 계약의 체결 사실 자체는 인정하면서도, 그에 따른 신청인의 소유권이전등기의무가 아직 이행 불능 상태에 빠졌다고는 볼 수 없다는 이유를 들어, 이행 불능을 전제로 이 사건 매매 계약에 따라 교부된 계약금의 배액 상환을 구하는 피신청인의 청구를 기각하는 취지인 사실" -/
  f3 : w.circumstance = some (.lostFinalFor true true)

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  intro h
  simp only [CancelGround, hf.f1, Changed, hf.f3] at h
  exact h (by simp [hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    securedOnEvent := true
    circumstance := some (.lostFinalFor true true) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2003Da18005
