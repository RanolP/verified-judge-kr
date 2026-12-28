import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1971-04-30 선고 71다586 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1971-04-30_71다586.md` (sha256 `bec598ed266480fd…`).
문장 대장: `docs/prov288/ledger/71다586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C71Da586

namespace I1

/-!
## 쟁점 71다586-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s8] 원문: ""특별한 사정이 있을때"에 해당하는 사유있음을 인정할 자료가 없다고 설시하였는바"

**미증명** (rule_gap): [순환] 온천수 용수권의 금전보상 가능성(moneySuffices)과 공사 중지 손해(grossHarm)가 상고이유로 다툰 점이다. 인정사실에서 이를 끌어내는 규칙은 없다. 두 사정의 유무가 정해지면 결론이 따른다는 것만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "민사소송법 제720조에서 말하는 "특별한 사정이 있을때"에 해당하는 사유있음을 인정할 자료가 없다" -/
  f1 : w.ground = some .special
  /-- [s8] 원문: "신청인등이 본건 가처분으로 인하여 공사를 중지하게 되면" -/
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

end VJK.Civil.ProvisionalCancel.Cases.C71Da586
