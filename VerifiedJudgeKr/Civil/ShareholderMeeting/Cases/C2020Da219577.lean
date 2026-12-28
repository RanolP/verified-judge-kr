import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2025-06-12 선고 2020다219577 (회사에관한소송[의결권구속약정을 위반한 주주총회 결의가 성립되자 약정 당사자가 상대방에게 의결권구속약정에서 정한 상태로 되돌리는 내용의 주주총회 안건에 찬성하는 의결권 행사를 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2025-06-12_2020다219577.md` (sha256 `8f030da12c13ace8…`).
문장 대장: `docs/shmeet376/ledger/2020다219577.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Da219577

namespace I1

/-!
## 쟁점 2020다219577-1 — 검증용(사후 검증)

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s19] 원문: "피고 측이 추천하여 선임된 이사 5인 중 3인의 이사를 해임하는 안건에 찬성하는 내용으로 의결권을 행사할 것을 구할 수 있다"

**미증명** (rule_gap): 주주 사이의 의결권구속약정의 효력(계약법)으로 정해졌고 규칙에 그 법리가 없다. 약정을 어긴 의결권 행사가 결의의 하자가 아니라는 것은 일반 법리로만 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2018. 8. 6. 개최된 임시주주총회" -/
  f1 : w.meetingDate = some 20180806
  /-- [s13] 원문: "3인의 이사를 추가로 선임하는 안건" -/
  f2 : w.matter = some .directorElection

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20180806
    matter := some .directorElection }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2020Da219577
