import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-06-13 선고 2018다261322 (주주지위부존재확인등[주주총회 결의의 존부 또는 효력을 다투는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-06-13_2018다261322.md` (sha256 `a88b7c1e1cd7799f…`).
문장 대장: `docs/shmeet376/ledger/2018다261322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2018Da261322

namespace I1

/-!
## 쟁점 2018다261322-1 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s60] 원문: "이 사건 주주총회 결의에는 그 결의가 존재한다고 볼 수 없을 정도의 중대한 하자가 있다."

**미증명** (other): 순환: 원고가 회사에 대해 7,000주의 주주권을 행사할 수 있는지가 다툰 점이다. 당시 주주명부에 적힌 사람들은 모두 총회에 참석했으므로, noticeScope = mostOmitted는 원고가 주주권을 행사할 수 있는 주주라는 법원의 결론을 받아야만 선다. 주주명부 기재의 적법성에 관한 법리는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "설립 당시 발행한 10,000주뿐이다" -/
  f1 : w.total = some 10000
  /-- [s41] 원문: "2014. 12. 3. 원고에 대한 소집통지 없이 임시주주총회를 개최하였다" -/
  f2 : w.held = some true
  /-- [s41] 원문: "피고는 2014. 12. 3. 원고에 대한 소집통지 없이 임시주주총회를 개최하였다" -/
  f3 : w.meetingDate = some 20141203

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    total := some 10000
    held := some true
    meetingDate := some 20141203 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다261322-2 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s15] 원문: "그 결의의 부존재 확인을 구할 확인의 이익이 없다."

**미증명** (rule_gap): 결의의 존재를 인정할 외관조차 없으면 부존재확인을 구할 이익이 없다는 법리가 규칙에 없다. NoInterest는 후임 임원이 선임된 경우만 다룬다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 주주총회에서는 ‘감사 선임의 건’에 관한 사항을 결의하였을 뿐" -/
  f1 : w.matter = some .auditorElection

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .auditorElection }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2018Da261322
