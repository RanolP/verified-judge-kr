import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2005-01-27 선고 2004다50143 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2005-01-27_2004다50143.md` (sha256 `de68b87e433be473…`).
문장 대장: `docs/stateprop72/ledger/2004다50143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2004Da50143

namespace I1

/-!
## 쟁점 2004다50143-1 — 검증용(사후 검증)

법원의 결론: 낸 돈을 부당이득으로 돌려받을 수 있다
[s9] 원문: "이 부분 변상금부과처분은 변상금부담의 주체를 오인한 하자가 있고 이러한 하자는 중대하고 명백하다고 할 것이어서 당연무효라고 할 것이므로"

**미증명** (vocab_gap): 순환: 부과처분이 당연무효라는 것은 이 법원이 부담 주체를 오인한 하자가 중대·명백하다고 판단해 낸 결론이다. levyState = void로 적으면 그 결론을 값으로 넣는 것이 된다. 점유하지 않은 기간의 변상금을 원고에게 부과했다는 사실에서 무효를 끌어내는 어휘·규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "오납금에 대한 원고의 부당이득금반환청구권" -/
  f1 : w.claim = some .refund

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .refund }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다50143-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되었다
[s9] 원문: "위 오납금에 대한 원고의 부당이득반환청구권은 이 사건 소 제기 이전에 이미 소멸시효가 완성되었다고 할 것이고"

**미증명** (vocab_gap): 순환: 다툰 점은 시효의 기산일이다(원고는 추가 부과일인 1997. 3. 14.을, 법원은 납부일인 1992. 12. 16.을 기산일로 보았다). accrued = 19921216으로 적으면 다툰 점의 답을 값으로 넣는 것이 된다. 납부일이라는 사실을 담는 필드와, 무효인 부과로 낸 돈은 납부한 때부터 시효가 진행한다는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "오납금에 대한 원고의 부당이득금반환청구권" -/
  f1 : w.claim = some .refund
  /-- [s9] 원문: "2002. 3. 9. 제기된 사실은 기록상 명백하므로" -/
  f2 : w.exercised = some 20020309

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .refund
    exercised := some 20020309 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2004Da50143
