import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2007-09-06 선고 2007다40000 (임시주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2007-09-06_2007다40000.md` (sha256 `5142ad2e59de9255…`).
문장 대장: `docs/shmeet376/ledger/2007다40000.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2007Da40000

namespace I1

/-!
## 쟁점 2007다40000-1 — 보정용

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s13] 원문: "원심이 주주총회결의의 취소를 구하는 이 사건 소가 그 제소기간을 준수하여 제기되었다고 판단한 것은 정당하고"

**미증명** (no_facts): 무효확인의 소를 낸 날과 취소의 소로 변경·추가한 날이 적혀 있지 않다. 기간을 지켰다는 판단만 있고 이것이 다툰 점이라 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "피고 회사는 2005. 9. 29. 주주들 전원이 참석한 가운데 임시주주총회를 개최하여" -/
  f1 : w.meetingDate = some 20050929

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050929 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007다40000-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s47] 원문: "이 사건 안건이 이사나 감사 누구에 대하여 어떠한 책임을 추궁하기 위한 것인지를 심리한 다음"

**미증명** (court_undetermined): 소외 1 등이 특별이해관계인인지 심리가 부족하다고 하여 파기환송했다. 누구의 어떤 책임을 추궁하는 안건인지 알 수 없어 tie도 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "피고 회사는 2005. 9. 29. 주주들 전원이 참석한 가운데 임시주주총회를 개최하여" -/
  f1 : w.meetingDate = some 20050929
  /-- [s31] 원문: "총 주식 70,000주 중 찬성 32,443주, 반대 37,557주로 부결된 사실" -/
  f2 : w.total = some 70000
  /-- [s31] 원문: "찬성 32,443주" -/
  f3 : w.votesFor = some 32443

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050929
    total := some 70000
    votesFor := some 32443 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2007Da40000
