import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1982-09-14 선고 80다2425 (임시주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1982-09-14_80다2425.md` (sha256 `3413a577df9709b9…`).
문장 대장: `docs/shmeet376/ledger/80다2425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C80Da2425

namespace I1

/-!
## 쟁점 80다2425-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s12] 원문: "임시주주총회결의와 이사회결의의 부존재확인이나 무효확인을 구할 법률상의 이익은 없다 할 것이므로 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 후임 선임 결의에 하자가 없다는 등 특별한 사정이 없다고 인정한 구절이 없다. 판결문은 '특별한 사정이 없는 한'이라고만 했으므로 ¬ successorDefective를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사의 이사, 감사 또는 대표이사로 선임되었다고 하는 피고 최 성, 한 학수, 김 정림, 이 상민과 소외 윤문희등이 모두 그 직을 사임하여 그 사임등기까지 경료되었고" -/
  f1 : w.officersLeft = some true
  /-- [s12] 원문: "그후 새로운 임시주주총회 및 이사회결의에 의하여 이사 등이 새로 선임되었다" -/
  f2 : w.successorsElected = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.successorDefective → NoInterest w := by
  intro h
  exact ⟨hf.f1, hf.f2, Or.inr h⟩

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

namespace I2

/-!
## 쟁점 80다2425-2 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s25] 원문: "본건 임시주주총회결의 무효확인의 소, 그 취소의 소, 그 부존재확인의소 및 이사회결의무효확인의 소를 모두 부적법하다하여 이를 각하한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: defendant_company
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "피고 최 성, 한학수, 김정림, 신현기, 이상민에 대한 원고의 본건 임시주주총회결의 무효확인의 소, 그 취소의 소, 그 부존재확인의소" -/
  f1 : w.defendantCompany = some false

theorem holding (w : World) (hf : Findings w) : WrongDefendant w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendantCompany := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C80Da2425
