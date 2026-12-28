import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-06-24 선고 2010다13541 (주주총회결의무효확인등)

원문: precedent-kr `민사/대법원/대법원_2010-06-24_2010다13541.md` (sha256 `70d541ab3c1fd6bb…`).
문장 대장: `docs/shmeet376/ledger/2010다13541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2010Da13541

namespace I1

/-!
## 쟁점 2010다13541-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s18] 원문: "이 사건 주주총회에서의 결의는 소집권한 없는 소외 1이 이사회의 소집결정 없이 소집한 주주총회에서 이루어진 것으로서 그 하자가 중대하여 법률상 존재하지 않는다고 보아야 할 것이다"

**미증명** (other): 순환: 소집한 사람의 이사 임기가 끝나 소집권한이 없는지가 다툰 점이다. 이사회의 소집결정이 없었다는 사실만으로는 취소사유에 그치고, 법원의 결론은 부존재다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이사회의 소집결정 없이 소집한 주주총회" -/
  f1 : w.boardDecided = some false
  /-- [s17] 원문: "그 주주총회 의사록에 따르면 소외 1, 소외 2, 소외 3이 주주로서 참석하여 원고를 이사에서 해임하고 소외 1과 소외 4를 이사로 선임한 것으로 기재되어 있는 사실, 피고 회사의 주주명부에 따르면 피고 회사의 발행주식 20,000주 중 원고와 소외 1이 6,000주씩을, 소외 2가 4,000주를, 소외 5와 소외 3이 2,000주씩을 각각 소유하는 것으로 등재되어 있으나" -/
  f2 : w.allAgreed = some false
  /-- [s17] 원문: "원고와 소외 1이 6,000주씩을, 소외 2가 4,000주를, 소외 5와 소외 3이 2,000주씩을 각각 소유하는 것으로 등재되어 있으나" -/
  f3 : w.soleShareholder = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConveningDefect w ∧ ¬ Cured w := by
  exact ⟨Or.inl hf.f1, not_cured w hf.f2 hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some false
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2010Da13541
