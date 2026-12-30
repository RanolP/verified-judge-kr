import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1995-02-24 선고 94다50427 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1995-02-24_94다50427.md` (sha256 `fc0ca93c59d54f05…`).
문장 대장: `docs/shmeet376/ledger/94다50427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C94Da50427

namespace I1

/-!
## 쟁점 94다50427-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s8] 원문: "위 임시주주총회 결의의 효력을 다투는 이 사건 소의 이익이 없는 것으로 판단한 것은 옳고"

**미증명** (other): 순환: NoInterest에 필요한 ¬ successorDefective(후임 선임 결의에 하자가 없음)는 상고이유가 사실오인과 의결권 제한 법리오해로 다툰 점이고, 판결문에는 "하자가 있다고 인정할 만한 아무런 증거가 없"다는 법원의 결론만 있다. 원자 사실로 풀 구절이 없어 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 임시주주총회에서 선임된 원심 판시 임원들이 모두 그 직에 취임하지 아니하거나 사임하고" -/
  f1 : w.officersLeft = some true
  /-- [s8] 원문: "그 후 새로운 주주총회 결의에 의하여 후임임원이 선출되어 그 선임등기까지 마쳐진" -/
  f2 : w.successorsElected = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.officersLeft = some true ∧ w.successorsElected = some true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officersLeft := some true
    successorsElected := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C94Da50427
