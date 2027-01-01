import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2003-07-11 선고 2001다45584 (주식매수선택권부여결의등부존재확인)

원문: precedent-kr `민사/대법원/대법원_2003-07-11_2001다45584.md` (sha256 `c65dd1b0cdf69078…`).
문장 대장: `docs/shmeet376/ledger/2001다45584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2001Da45584

namespace I1

/-!
## 쟁점 2001다45584-1 — 보정용

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s8] 원문: "주위적 청구인 부존재확인의 소의 제소시점에 제기된 것으로 취급하여 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 부존재확인의 소를 낸 날과 취소의 소를 더한 날이 판결문에 없다. 기간 안에 냈다는 결론만 있어 Timely를 날짜에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "같은 날 22:15경 주식 수 합계 1억 53,810,788주(51.49%)의 의결권 대리행사를 위임받은 소외 3이 참석한 가운데 은행장직무대행실에서 제37회 정기주주총회를 개최하였고" -/
  f1 : w.meetingDate = some 20000318

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20000318 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다45584-2 — 보정용

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s16] 원문: "원고의 제소자격을 다투는 상고이유의 주장은 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: any_shareholder_sues
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 피고 은행의 보통주 7주를 소유하고 있는 주주인 사실" -/
  f1 : w.plaintiff = some .shareholder

theorem holding (w : World) (hf : Findings w) : StandingOk w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2001다45584-3 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s14] 원문: "이 사건 주주총회의 소집절차는 일부 주주에 대하여 주주총회 참석의 기회를 박탈함으로써 현저하게 불공정하였다 할 것이다"

**미증명** (other): 순환: 소집절차가 현저하게 불공정한지가 바로 다툼인데 규칙의 unfair는 평가 술어다. 바탕 사실(개회가 12시간 늦어짐, 장소 변경을 기다리던 주주에게 알리지 않음)을 적을 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "같은 날 22:15경 주식 수 합계 1억 53,810,788주(51.49%)의 의결권 대리행사를 위임받은 소외 3이 참석한 가운데 은행장직무대행실에서 제37회 정기주주총회를 개최하였고" -/
  f1 : w.meetingDate = some 20000318
  /-- [s18] 원문: "이 사건 주주총회의 결의 중 임원에 대하여 주식매수선택권을 부여하기로 하는 부분" -/
  f2 : w.matter = some .stockOption
  /-- [s10] 원문: "같은 해 3. 3. 자로 그 소집통지 및 공고를 한 사실" -/
  f3 : w.noticeSent = some 20000303
  /-- [s10] 원문: "제37회 정기주주총회를 개최하기로 의결하고" -/
  f4 : w.boardDecided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20000318
    matter := some .stockOption
    noticeSent := some 20000303
    boardDecided := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.ShareholderMeeting.Cases.C2001Da45584
