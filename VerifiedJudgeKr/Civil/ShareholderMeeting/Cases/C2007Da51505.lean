import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-03-11 선고 2007다51505 (이사선임결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2010-03-11_2007다51505.md` (sha256 `dfe1c1afe0c3a6be…`).
문장 대장: `docs/shmeet376/ledger/2007다51505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2007Da51505

namespace I1

/-!
## 쟁점 2007다51505-1 — 보정용

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s11] 원문: "위 추가적 병합 당시 이미 2개월의 제소기간이 도과되었음이 역수상 명백하므로 부적법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2005. 4. 29. 개최된 피고 회사의 임시주주총회" -/
  f1 : w.meetingDate = some 20050429
  /-- [s10] 원문: "정관변경결의 및 감사선임결의에 대하여 그 결의의 날로부터 2개월이 지난 후인 2006. 5. 17. 및 같은 해 7. 19.에 주주총회결의 무효확인의 소를 각각 추가적으로 병합한 사실" -/
  f2 : w.priorSuitFiled = some 20060517
  /-- [s10] 원문: "원고는 2006. 11. 1. 위 각 결의에 대한 주주총회결의 무효확인의 소를 주주총회결의 취소의 소로 변경하면서" -/
  f3 : w.suitFiled = some 20061101
  /-- [s10] 원문: "위 임시주주총회에서 이루어진 정관변경결의" -/
  f4 : w.matter = some .charterAmend
  /-- [s10] 원문: "원고는 2006. 11. 1. 위 각 결의에 대한 주주총회결의 무효확인의 소를 주주총회결의 취소의 소로 변경하면서" -/
  f5 : w.suitKind = some .cancel

theorem holding (w : World) (hf : Findings w) : TimeBarred w := by
  refine ⟨hf.f5, 20050429, 20061101, 20060517, hf.f1, hf.f3, hf.f2, ?_, ?_⟩ <;>
  · rintro (h | ⟨_, _, _, h⟩) <;> exact absurd h (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050429
    priorSuitFiled := some 20060517
    suitFiled := some 20061101
    matter := some .charterAmend
    suitKind := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007다51505-2 — 보정용

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s18] 원문: "위와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: register_presumed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2005. 4. 29. 개최된 피고 회사의 임시주주총회" -/
  f1 : w.meetingDate = some 20050429
  /-- [s10] 원문: "그 결의의 날로부터 2개월 내인 2005. 6. 29. 주주총회결의 무효확인의 소를 제기한 사실" -/
  f2 : w.priorSuitFiled = some 20050629
  /-- [s10] 원문: "소외 1을 이사로 선임한 결의" -/
  f3 : w.matter = some .directorElection
  /-- [s17] 원문: "피고 회사의 주주명부에는 원고가 총 발행주식 38,000주 중 6,000주를 소유한 주주로 등재되어 있는 사실을 인정한 다음" -/
  f4 : w.entry = some .listed
  /-- [s17] 원문: "원고는 위 주식에 관하여 명의를 대여한 형식주주에 불과하므로 이 사건 이사선임결의 취소를 구할 수 없다는 취지의 주장에 대하여, 그 주장사실을 인정할 만한 증거가 부족하다는 이유로 이를 배척하였다" -/
  f5 : w.nomineeShown = some false

theorem holding (w : World) (hf : Findings w) : RegisterStanding w := by
  exact ⟨hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050429
    priorSuitFiled := some 20050629
    matter := some .directorElection
    entry := some .listed
    nomineeShown := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2007다51505-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s28] 원문: "주주총회결의의 취소사유에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 나머지 주주명부상의 주주들이 의결권을 행사할 권한이 없는 형식상의 주주인지 심리하지 않았다는 이유로 파기환송해, 취소사유가 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2005. 4. 14. 이사회 결의를 거쳐" -/
  f1 : w.boardDecided = some true
  /-- [s23] 원문: "같은 날 당시 주주명부상의 주주로 등재된 원고, 소외 1, 소외 2, 소외 3, 소외 4, 소외 5, 소외 6에게 2005. 4. 29. 자 임시주주총회의 소집을 통지한 다음" -/
  f2 : w.noticeSent = some 20050414
  /-- [s23] 원문: "2005. 4. 29. 위 주주들이 참가한 가운데 임시주주총회가 개최되어" -/
  f3 : w.meetingDate = some 20050429
  /-- [s23] 원문: "소외 1을 이사로 선임하는 이 사건 이사선임결의" -/
  f4 : w.matter = some .directorElection
  /-- [s23] 원문: "피고 회사의 총 발행주식 38,000주" -/
  f5 : w.total = some 38000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some true
    noticeSent := some 20050414
    meetingDate := some 20050429
    matter := some .directorElection
    total := some 38000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.ShareholderMeeting.Cases.C2007Da51505
