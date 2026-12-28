import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 인천지방법원 2004-11-24 선고 2004노1073 (총포·도검·화약류등단속법위반·도로교통법위반(무면허운전))

원문: precedent-kr `형사/하급심/인천지방법원_2004-11-24_2004노1073.md` (sha256 `b5718ee364e63990…`).
문장 대장: `docs/admappeal27/ledger/2004노1073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2004No1073

namespace I1

/-!
## 쟁점 2004노1073-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s22] 원문: "결국 이 사건 면허정지처분은 적법한 통지가 이루어졌다고 볼 수 없다"

**미증명** (other): 순환: 송달되지 않았다고 하려면 피고인이 알 수 있는 상태에 놓이지 않았다는 판단(¬ w.inSphere)이 필요한데, 도달 여부가 바로 다툰 점이다. 등기우편이 반송되어 배달 추정이 서지 않는다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2차 통지서를 광주 남구 월산동에 등기우편으로 발송하였는데 이것이 반송되었으며" -/
  f1 : w.delivery = some .paper
  /-- [s19] 원문: "2차 통지서를 광주 남구 월산동에 등기우편으로 발송하였는데 이것이 반송되었으며" -/
  f2 : w.registered = some true
  /-- [s19] 원문: "2차 통지서를 광주 남구 월산동에 등기우편으로 발송하였는데 이것이 반송되었으며" -/
  f3 : w.returned = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.registered = some true ∧ w.returned = some false ∧ ¬ w.mailRebutted) := by
  simp [hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .paper
    registered := some true
    returned := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004노1073-2 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s24] 원문: "이 사건 면허정지처분의 공고가 적법하다고 볼 증거가 없다"

**미증명** (other): 순환: 공고로 송달할 수 없다고 하려면 주소를 통상적인 방법으로 확인할 수 없는 경우도 송달이 불가능한 경우도 아니라는 판단이 필요한데, 소재불명 여부가 바로 다툰 점이다. 반송사유가 적혀 있지 않은 점과 주민등록이 그대로인 점에서 그 판단을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2003. 12. 6. 이 사건 면허정지처분을 공고한 사실" -/
  f1 : w.delivery = some .publicNotice
  /-- [s19] 원문: "2003. 12. 6. 이 사건 면허정지처분을 공고한 사실" -/
  f2 : w.noticeOn = some 20031206

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .publicNotice
    noticeOn := some 20031206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C2004No1073
