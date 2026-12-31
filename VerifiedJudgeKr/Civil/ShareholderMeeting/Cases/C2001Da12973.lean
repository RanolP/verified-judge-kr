import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2001-05-15 선고 2001다12973 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2001-05-15_2001다12973.md` (sha256 `9683f26397d4360b…`).
문장 대장: `docs/shmeet376/ledger/2001다12973.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2001Da12973

namespace I1

/-!
## 쟁점 2001다12973-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s21] 원문: "주주들이 임시의장을 선출하여 총회를 진행한 것은 적법하다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: chair_replaced
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 회사는 1999. 3. 27. 제39차 정기주주총회(이하 '이 사건 주주총회'라고 한다)를 개최한 바 있고" -/
  f1 : w.meetingDate = some 19990327
  /-- [s8] 원문: "액면가 5,000원의 기명식 보통주식 134만 주를 발행하여" -/
  f2 : w.total = some 1340000
  /-- [s10] 원문: "참석한 549,015주(발행주식 총수의 40.9%)의 주주 전원의 동의로" -/
  f3 : w.present = some 549015
  /-- [s10] 원문: "참석한 549,015주(발행주식 총수의 40.9%)의 주주 전원의 동의로" -/
  f4 : w.votesFor = some 549015
  /-- [s10] 원문: "위 소외 5 및 소외 6, 소외 7, 소외 8, 소외 9를 이사로, 소외 10을 감사로 각 선임한 후" -/
  f5 : w.matter = some .directorElection
  /-- [s8] 원문: "피고 회사는 1999. 3. 27. 제39차 정기주주총회(이하 '이 사건 주주총회'라고 한다)를 개최한 바 있고" -/
  f6 : w.held = some true
  /-- [s10] 원문: "'적대적 M&A 문제가 해결될 때까지 회의를 연기하겠다'고 일방적으로 선언하고 퇴장하였으나" -/
  f7 : w.chairLeft = some true
  /-- [s10] 원문: "594,015주의 주주가 속회를 결의하여 임시의장으로 시그마창투의 대표이사인 소외 5(현재 피고 회사의 대표이사)를 선출하고 회의를 진행하여" -/
  f8 : w.remainingContinued = some true
  /-- [s21] 원문: "의사진행을 방해하였다는 점을 인정하기에 부족하고" -/
  f9 : w.obstructed = some false

theorem holding (w : World) (hf : Findings w) : ChairReplaced w ∧ QuorumMet w := by
  refine ⟨⟨hf.f7, hf.f8, hf.f9⟩, 19990327, .directorElection, 1340000, 549015, 549015, hf.f1, hf.f5, hf.f2, hf.f3, hf.f4, ?_⟩
  simp only [Meets, level, base]
  rw [if_neg (by decide)]
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19990327
    total := some 1340000
    present := some 549015
    votesFor := some 549015
    matter := some .directorElection
    held := some true
    chairLeft := some true
    remainingContinued := some true
    obstructed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다12973-2 — 보정용

법원의 결론: 문제된 의결권을 행사할 수 있다
[s13] 원문: "의결권을 대리행사하는 경우에는 위 규정이 유추적용되지 않는다고 판단하여 이 점에 관한 원고의 주장을 모두 배척하였는바"

이 판결이 스스로 세운 법리로 증명함: proxy_not_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주주총회의 개별안건에 대한 찬·부의 의견을 표시할 수 있는 위임장에 주주들의 의견을 기재하도록 하여 의결권의 대리행사를 권유한 결과" -/
  f1 : w.proxyForMeeting = some true
  /-- [s9] 원문: "이 사건 주주총회의 개별안건에 대한 찬·부의 의견을 표시할 수 있는 위임장에 주주들의 의견을 기재하도록 하여 의결권의 대리행사를 권유한 결과 위 111명의 주주로부터 의결권 대리행사를 위임받았다" -/
  f2 : w.proxyWithViews = some true

theorem holding (w : World) (hf : Findings w) : ProxyNotAcquisition w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    proxyForMeeting := some true
    proxyWithViews := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2001Da12973
