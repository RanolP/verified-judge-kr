import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1980-01-29 선고 79다1322 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1980-01-29_79다1322.md` (sha256 `af79be74fd51a75f…`).
문장 대장: `docs/shmeet376/ledger/79다1322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da1322

namespace I1

/-!
## 쟁점 79다1322-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s8] 원문: "원고가 피고 회사의 주주·이사·채권자임을 전제로 한 이건 소는 확인의 이익이 없어 부적법하다고 하여 이를 각하하였는 바, 기록에 비추어 보니, 원심의 위와 같은 사실인정이나 판단은 적법하며"

**미증명** (rule_gap): 부존재확인의 소의 확인의 이익(주권 교부가 없어 주주가 되지 못한 양수인, 결의로 구체적 영향을 받지 않는 채권자)을 정하는 규칙이 없다. StandingBad는 취소의 소의 적격이다. 주주·이사가 아니라는 것은 다투어진 점의 결론이라 전제로도 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1976.2.25자 이건 주주총회" -/
  f1 : w.meetingDate = some 19760225

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19760225 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C79Da1322
