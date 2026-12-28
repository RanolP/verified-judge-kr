import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1967-01-24 선고 66다2127 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1967-01-24_66다2127.md` (sha256 `e44bbe3c79e7a7c9…`).
문장 대장: `docs/prov288/ledger/66다2127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C66Da2127

namespace I1

/-!
## 쟁점 66다2127-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s11] 원문: "위와 같은 특별한 사정이 있는 이상, 본건 가처분을 취소한 원심조처에는 아무 잘못이 없는 것"

**미증명** (rule_gap): [순환] 피보전청구권이 금전적 보상으로 목적을 달할 수 있는지(moneySuffices)가 상고이유로 다툰 점이다. 현저한 손해는 판단하지 않았다. 인정사실에서 이를 끌어내는 규칙은 없다. 두 사정의 유무가 정해지면 결론이 따른다는 것만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위와 같은 특별한 사정이 있는 이상, 본건 가처분을 취소한 원심조처" -/
  f1 : w.ground = some .special
  /-- [s11] 원문: "이 사건 가처분결정에 의하여" -/
  f2 : w.measure = some .injunction

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.moneySuffices ∨ w.grossHarm) → CancelGround w := by
  intro h
  simp only [CancelGround, hf.f1]
  exact ⟨hf.f2, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .special
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C66Da2127
