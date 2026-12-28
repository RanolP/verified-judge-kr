import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1990-05-08 선고 90누1342 (방위병입영처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-05-08_90누1342.md` (sha256 `aef801f392fd6a20…`).
문장 대장: `docs/mil88/ledger/90누1342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C90Nu1342

namespace I1

/-!
## 쟁점 90누1342-1 — 보정용

법원의 결론: 처분이 위법하다
[s17] 원문: "이 사건 방위병입영처분의 취소를 명한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: void_dismissal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "의무종사기간 중에 '퇴직하거나 해당 전문분야에 종사하지 아니한 자'에 해당하는 것은 아님" -/
  f1 : w.basis = some .retired
  /-- [s16] 원문: "해고무효의 확인을 구하는 소를 제기하여 승소판결이 확정되었다" -/
  f2 : w.dismissalVoided = some true

theorem holding (w : World) (hf : Findings w) : ¬ CancelLawful w := by
  refine not_lawful_of_basis w ?_
  simp [BasisMet, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .retired
    dismissalVoided := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C90Nu1342
