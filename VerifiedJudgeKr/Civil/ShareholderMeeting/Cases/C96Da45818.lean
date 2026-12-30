import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1998-09-08 선고 96다45818 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1998-09-08_96다45818.md` (sha256 `16f9e1b0b1115a9c…`).
문장 대장: `docs/shmeet376/ledger/96다45818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C96Da45818

namespace I1

/-!
## 쟁점 96다45818-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s11] 원문: "형식주주들에 대하여 그들이 진정한 주주가 아님을 쉽게 증명할 수 있었다고 보여진다"

**미증명** (rule_gap): 형식주주의 의결권 행사는 회사가 형식주주임을 알았거나 중대한 과실로 몰랐고 쉽게 증명해 거절할 수 있었을 때만 위법하다는 법리(주주명부의 면책적 효력)가 규칙에 없다. 그 요건을 말하지 않고 ineligibleVoted = some true로 옮기면 다툰 점(행사의 위법)을 전제로 받는 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 회사는 발행주식 200,000주 중" -/
  f1 : w.total = some 200000
  /-- [s9] 원문: "원고의 참여 없이 이사 등 임원을 선임하고" -/
  f2 : w.matter = some .directorElection
  /-- [s9] 원문: "실질적으로 원고가 100,000주를" -/
  f3 : w.plaintiff = some .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    total := some 200000
    matter := some .directorElection
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C96Da45818
