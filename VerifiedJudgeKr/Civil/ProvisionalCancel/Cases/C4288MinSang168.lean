import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1955-07-21 선고 4288민상168 (가옥명도가처분결정취소신립)

원문: precedent-kr `민사/대법원/대법원_1955-07-21_4288민상168.md` (sha256 `9b600710e7a74133…`).
문장 대장: `docs/prov288/ledger/4288민상168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C4288MinSang168

namespace I1

/-!
## 쟁점 4288민상168-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "원심이 본건에 있어서 여사한 견지에서 본건 가처분 취소 신립을 인용하였음은 그 직권당행이라 할 것이며 소호도 위법이라 할 수 없을 것이다"

**미증명** (rule_gap): [순환] 상고이유 제3점이 다툰 것이 바로 본안 공소심 판결이 상고심에서 취소될 염려가 없는지이다(s11·s12). reversalUnlikely는 그 판단 자체이고 그것 하나로 결론이 정해지므로 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "가처분결정을 취소할 사정의변경이 있다고 인정할 수 있는 것이다 따라서 원심이 본건에 있어서 여사한 견지에서 본건 가처분 취소 신립을 인용하였음" -/
  f1 : w.ground = some .changed
  /-- [s12] 원문: "가처분사건의 본안소송이 제2심에서 가처분신청인의 패소로 되였을 때에는 그 판결이 확정되기 전이라도 법원의 자유재량에 의하여 그 판결이 상급심에서 취소될 염려없다고 인정되는 경우에는 민사소송법 제756조제747조에 의하여 가처분결정을 취소할 사정의변경이 있다고 인정할 수 있는 것이다 따라서 원심이 본건에 있어서 여사한 견지에서" -/
  f2 : w.circumstance = some .lostPending
  /-- [s12] 원문: "본건 가처분 취소 신립" -/
  f3 : w.measure = some .injunction

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.reversalUnlikely := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostPending
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C4288MinSang168
