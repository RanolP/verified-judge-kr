import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1987-10-28 선고 87다카645 (특별사정에의한가처분취소)

원문: precedent-kr `민사/대법원/대법원_1987-10-28_87다카645.md` (sha256 `2b8b3af7843b85a0…`).
문장 대장: `docs/prov288/ledger/87다카645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C87DaKa645

namespace I1

/-!
## 쟁점 87다카645-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "가처분을 취소하였는 바, 원심의 위 인정판단에 소론과 같은 채증법칙위배, 심리미진, 법리오해의 위법이 없다"

**미증명** (rule_gap): [순환] 공유지분권의 금전보상 가능성(moneySuffices)과 공사 중지로 인한 막대한 손해(grossHarm)의 인정이 상고이유로 다툰 점이다. 인정사실에서 이를 끌어내는 규칙은 없다. 두 사정의 유무가 정해지면 결론이 따른다는 것만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "특별사정에 의한 가처분취소신청을 제기한 사실" -/
  f1 : w.ground = some .special
  /-- [s7] 원문: "공사중지가처분신청을 인용한 사실" -/
  f2 : w.measure = some .injunction
  /-- [s7] 원문: "신청인은 1986.9.12 피신청인들을 상대로 원심법원에 특별사정에 의한 가처분취소신청을 제기한" -/
  f3 : w.cancelAppliedOn = some 19860912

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
    measure := some .injunction
    cancelAppliedOn := some 19860912 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C87DaKa645
