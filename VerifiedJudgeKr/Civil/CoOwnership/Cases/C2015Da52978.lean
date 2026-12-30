import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2016-10-27 선고 2015다52978 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2016-10-27_2015다52978.md` (sha256 `17a3a5d3745d3ad0…`).
문장 대장: `docs/coown265/ledger/2015다52978.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2015Da52978

namespace I1

/-!
## 쟁점 2015다52978-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s21] 원문: "그에 따른 등기가 마쳐지지 않은 이상 곧바로 원고가 이 사건 지분에 관한 소유권을 취득하였다고 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: waiver_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "소외 1의 지분 포기 의사표시로써 원고는 소외 1이나 그 상속인인 소외 2 등에 대하여 이 사건 지분에 관한 소유권이전등기청구권을 가지게 되었다" -/
  f1 : w.waived = some true
  /-- [s15] 원문: "위 판결에 따른 소유권이전등기가 마쳐지지 않은 상태에서" -/
  f2 : w.waiverRegistered = some false

theorem holding (w : World) (hf : Findings w) : WaiverPending w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waived := some true
    waiverRegistered := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다52978-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s24] 원문: "피고에게 부당이득반환의무가 있다고 판단하였는바, 기록에 비추어 살펴보면 원심의 결론은 수긍할 수 있고"

**미증명** (rule_gap): 포기된 지분의 등기청구권을 가진 종전 공유자와, 권원 없이 그 지분을 등기받아 처분한 사람 사이의 부당이득이다. 규칙의 UnjustGain은 공유물을 배타적으로 점유·사용해 얻은 차임 상당 이득만 다루고, 지분의 처분으로 얻은 이득은 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "소외 1의 지분 포기 의사표시로써 원고는 소외 1이나 그 상속인인 소외 2 등에 대하여 이 사건 지분에 관한 소유권이전등기청구권을 가지게 되었다" -/
  f1 : w.waived = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waived := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2015Da52978
