import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 광주고등법원 1990-01-16 선고 89구953 (방위병입영처분취소)

원문: precedent-kr `일반행정/하급심/광주고등법원_1990-01-16_89구953.md` (sha256 `f3184b98a14e6229…`).
문장 대장: `docs/mil88/ledger/89구953.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C89Gu953

namespace I1

/-!
## 쟁점 89구953-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다
[s16] 원문: "피고가 한 위 입영통지처분은 위법하다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 해고가 무효임을 확인한다는 판결이 선고되었고 위 판결은 대법원의 상고허가신청 기각 결정에 의하여 그대로 확정된 사실" -/
  f1 : w.dismissalVoided = some true
  /-- [s9] 원문: "징계해고된 것이 특례보충역에 편입된 자에 대하여 방위소집할 수 있는 사유인 위 개정전 병역법 제46조 제2항 제1호 소정의 의무종사기간 중 퇴직하거나 해당전문분야에 종사하지 아니한 때에 해당한다고 보아" -/
  f2 : w.basis = some .dismissedOldItem1

theorem holding (w : World) (hf : Findings w) : ¬ CancelLawful w := by
  refine not_lawful_of_basis w ?_
  simp [BasisMet, RetiredGround, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dismissalVoided := some true
    basis := some .dismissedOldItem1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C89Gu953
