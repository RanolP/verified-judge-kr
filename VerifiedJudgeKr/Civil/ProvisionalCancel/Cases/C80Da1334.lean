import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1981-01-13 선고 80다1334 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1981-01-13_80다1334.md` (sha256 `43bf8d51dd90f820…`).
문장 대장: `docs/prov288/ledger/80다1334.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C80Da1334

namespace I1

/-!
## 쟁점 80다1334-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s18] 원문: "이런 취지에서 한 원심의 판단은 정당하고"

**미증명** (rule_gap): [순환] 의장권의 금전보상 가능성(moneySuffices)과 신청인의 현저한 손해(grossHarm)가 모두 상고이유(제3점)로 다툰 점이다. 인정사실에서 이를 끌어내는 규칙은 없다. 두 사정의 유무가 정해지면 결론이 따른다는 것만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "특별사정이 있음을 이유로 하는 동 가처분취소 신청임이 분명한 바" -/
  f1 : w.ground = some .special
  /-- [s10] 원문: "이미 발부된 가처분 결정에 대하여" -/
  f2 : w.measure = some .injunction

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.moneySuffices → ¬ w.grossHarm → ¬ CancelGround w := by
  intro h1 h2
  simp only [CancelGround, hf.f1]
  intro ⟨_, h⟩
  exact h.elim h1 h2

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

end VJK.Civil.ProvisionalCancel.Cases.C80Da1334
