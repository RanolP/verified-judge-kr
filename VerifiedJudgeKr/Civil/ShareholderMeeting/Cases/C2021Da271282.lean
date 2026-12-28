import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-11-10 선고 2021다271282 (임시주주총회결의무효확인의소)

원문: precedent-kr `민사/대법원/대법원_2022-11-10_2021다271282.md` (sha256 `b730c9c77960c0a0…`).
문장 대장: `docs/shmeet376/ledger/2021다271282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2021Da271282

namespace I1

/-!
## 쟁점 2021다271282-1 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s35] 원문: "그 총회에서 이루어진 이 사건 총회결의는 법률상 존재하지 않는다고 보아야 한다"

**미증명** (other): 순환: 소외 1에게 소집권한이 있는지와 이사회 결의가 유효한지가 바로 다툰 점이고, 이를 말하는 구절은 법원의 결론(s34, s35)뿐이다. 유죄판결 확정으로 퇴임대표이사의 권리의무를 잃는다는 법리(특정경제범죄법 제14조, 상법 제386조)와 이사회의 의사정족수는 규칙에 없어 원자 사실에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소외 1은 2019. 11. 6. 피고의 임시주주총회 소집통지를 하였고" -/
  f1 : w.noticeSent = some 20191106
  /-- [s20] 원문: "소외 1은 2019. 11. 6. 피고의 임시주주총회 소집통지를 하였고, 이에 따라 같은 달 26일 피고의 임시주주총회" -/
  f2 : w.meetingDate = some 20191126
  /-- [s20] 원문: "같은 달 26일 피고의 임시주주총회(이하 ‘이 사건 총회’라 한다)가 개최되어 제1심 판시 별지 1 목록 기재와 같은 내용의 결의(이하 ‘이 사건 총회결의’라 한다)가 이루어졌다" -/
  f3 : w.held = some true
  /-- [s8] 원문: "원고는 피고의 주주이다" -/
  f4 : w.plaintiff = some .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeSent := some 20191106
    meetingDate := some 20191126
    held := some true
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2021Da271282
