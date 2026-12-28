import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2002-12-24 선고 2000다69927 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_2002-12-24_2000다69927.md` (sha256 `94d40a0c1d4dc7e6…`).
문장 대장: `docs/shmeet376/ledger/2000다69927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2000Da69927

namespace I1

/-!
## 쟁점 2000다69927-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 수긍할 수 있고"

**미증명** (no_facts): 주주 3명이 모두 출석했다는 사실은 있으나 총회 개최에 동의하고 이의 없이 결의했다는 구절이 없어 allAgreed로 옮길 수 없다. 소집권자와 소집통지에 관한 구절도 없어 부존재사유가 없다는 것도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 회사의 1996. 6. 27. 자 임시주주총회" -/
  f1 : w.meetingDate = some 19960627
  /-- [s9] 원문: "소외 1 등 주주 3명이 모두 출석하여 적법하게 개최되어 원고들을 대표이사와 이사로 선임하는 등의 내용으로 결의한 사실" -/
  f2 : w.held = some true
  /-- [s9] 원문: "원고들을 대표이사와 이사로 선임하는 등의 내용으로 결의한 사실" -/
  f3 : w.matter = some .directorElection

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19960627
    held := some true
    matter := some .directorElection }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다69927-2 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s18] 원문: "1996. 11. 21. 자 임시주주총회의 소집절차에 관한 앞서의 하자가 치유되어 그것이 유효하게 된다고 볼 수는 없다"

**미증명** (other): 순환: 주식양도 약정이 해제된 뒤에도 명부상 주주를 기준으로 전원출석을 가리는지, 소집한 사람에게 권한이 있는지가 다툰 점이다. 이사회 결의가 없었다는 사실만으로는 취소사유에 그치고, 법원의 결론은 부존재다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이사회의 소집결의도 없이 단독으로 임시주주총회를 소집하여" -/
  f1 : w.boardDecided = some false
  /-- [s15] 원문: "소외 2와 함께 피고 회사의 1996. 11. 21. 자 임시주주총회를 개최하여" -/
  f2 : w.meetingDate = some 19961121
  /-- [s18] 원문: "피고 회사의 발행주식은 원고 1과 소외 1이 각 1,750주, 원고 1의 처인 소외 4가 1,500주를 소유하게 되었고" -/
  f3 : w.soleShareholder = some false
  /-- [s15] 원문: "원고 1을 피고 회사의 대표이사 겸 이사에서 해임하는 등의 결의를 한 사실" -/
  f5 : w.matter = some .directorRemoval

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConveningDefect w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some false
    meetingDate := some 19961121
    soleShareholder := some false
    matter := some .directorRemoval }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2000Da69927
