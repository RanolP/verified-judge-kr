import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2020-04-09 선고 2018다290436 (부당이득금반환청구의소)

원문: precedent-kr `민사/대법원/대법원_2020-04-09_2018다290436.md` (sha256 `387bd11b30dcb82b…`).
문장 대장: `docs/shmeet376/ledger/2018다290436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2018Da290436

namespace I1

/-!
## 쟁점 2018다290436-1 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s16] 원문: "피고에게 지급된 이 사건 특별성과급은 모두 법률상 원인 없이 이루어진 부당이득에 해당한다"

**미증명** (rule_conflict): 주주총회가 이사의 보수한도액을 정한 사실(s15)을 규칙대로 옮기면 meetingPay = .fixed여서 PayFixed가 되고 PayBarred가 부정된다. 법원은 특별성과급의 일부가 한도액 안에 있어도 그 지급에 관한 결의가 없으면 무효라고 보았다. 규칙은 한도를 정한 것과 그 지급을 정한 것을 가르지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 원고의 대표이사로서" -/
  f1 : w.office = some .director
  /-- [s13] 원문: "원고 정관에는 이사의 보수에 관하여 주주총회의 결의로 정하도록 규정하고 있는데" -/
  f2 : w.charterPay = some .absent
  /-- [s15] 원문: "주주총회에서 정한 이사의 보수한도액 내에 있다는 사정" -/
  f3 : w.meetingPay = some .fixed
  /-- [s14] 원문: "주주총회의 결의 없이 회사의 대주주에 불과한 사내이사인 소외인의 의사결정만 있었다면" -/
  f4 : w.allConsentPay = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .fixed
    allConsentPay := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2018Da290436
