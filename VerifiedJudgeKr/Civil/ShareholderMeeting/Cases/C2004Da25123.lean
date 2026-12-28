import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-12-10 선고 2004다25123 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_2004-12-10_2004다25123.md` (sha256 `658c2935890a910b…`).
문장 대장: `docs/shmeet376/ledger/2004다25123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2004Da25123

namespace I1

/-!
## 쟁점 2004다25123-1 — 보정용

법원의 결론: 보수 청구(보유)가 제388조로 막히지 않는다
[s12] 원문: "원고는 피고 회사에 대하여 위 퇴직금규정에 따른 임원퇴직금청구권을 행사할 수 있다"

**미증명** (other): 순환: 피고 회사가 소외 1의 사실상 1인회사이고 그 결재·승인이 주주총회 결의에 갈음한다는 것이 다투어진 점의 결론이다. 원자 사실은 소외 1의 자녀들과 △△△ 주식회사 명의로 약 98%를 가졌고 나머지 약 2%는 다른 법인주주가 가졌다는 것이어서 1인회사라는 것을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1993. 9. 6. 전문경영인으로 피고의 대표이사에 취임한 이후" -/
  f1 : w.office = some .director
  /-- [s9] 원문: "위 퇴직금규정 작성에 관하여 따로 주주총회의사록이 작성되거나 주주총회 결의가 이루어진 바는 없는 사실" -/
  f2 : w.meetingPay = some .absent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    meetingPay := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다25123-2 — 보정용

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s21] 원문: "이를 이사회가 대표이사를 해임한 경우에도 유추 적용할 것은 아니고"

이 판결이 스스로 세운 법리로 증명함: rep_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고의 이사회는 2002. 1. 15. 원고를 대표이사에서 해임하고 비상근이사로 하며" -/
  f1 : w.removedFrom = some .repOnly
  /-- [s9] 원문: "그 임기는 3년으로 한다고 규정되어 있는데" -/
  f2 : w.term = some .fixed

theorem holding (w : World) (hf : Findings w) : NoRemovalDamages w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl hf.f1)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedFrom := some .repOnly
    term := some .fixed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2004Da25123
