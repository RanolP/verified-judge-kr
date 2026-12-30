import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2006-03-23 선고 2003두11124 (시정명령등무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2006-03-23_2003두11124.md` (sha256 `a7f24c93d437f517…`).
문장 대장: `docs/admappeal27/ledger/2003두11124.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2003Du11124

namespace I1

/-!
## 쟁점 2003두11124-1 — hold-out(사후 검증)

법원의 결론: 송달(도달)되어 효력이 있다
[s15] 원문: "우편송달로서 적법하다 할 것이므로"

**미증명** (no_facts): 규칙의 도달(`Reached`)에는 누가 받았는지, 또는 등기우편이 반송되지 않았다는 사실이 필요한데 판결문은 "등기우편으로 송달하였음"이라고만 한다. 다툰 점(국내에 주소 등이 없는 외국사업자에게도 우편송달을 할 수 있는가)을 가르는 어휘도 규칙에 없다. "적법하다"는 결론을 `w.inSphere`로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "‘의결서 정본’을 등기우편으로 송달하였음을 알 수 있고" -/
  f1 : w.delivery = some .paper
  /-- [s14] 원문: "‘의결서 정본’을 등기우편으로 송달하였음을 알 수 있고" -/
  f2 : w.registered = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .paper
    registered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2003Du11124
