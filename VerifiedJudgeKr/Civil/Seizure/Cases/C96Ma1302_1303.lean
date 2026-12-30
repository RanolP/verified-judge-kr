import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1996-12-24 선고 96마1302_1303 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_1996-12-24_96마1302_1303.md` (sha256 `b33b755940ec91ff…`).
문장 대장: `docs/seiz246/ledger/96마1302_1303.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C96Ma1302_1303

namespace I1

/-!
## 쟁점 96마1302_1303-1 — 보정용

법원의 결론: 압류금지채권이 아니다
[s10] 원문: "이 사건 예금채권 중 위 보조금이 입금된 부분은 압류가 금지된 것으로 볼 수 없다"

**미증명** (no_facts): 신청일·명령일·송달일을 말하는 구절이 없다. 규칙은 신청이 2011. 7. 6. 전이어야 예금에 금지되는 부분이 없다고 하는데, 판결문에는 신청을 기각한 제1심 결정의 날짜(1995. 12. 21.)만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 피압류채권은 위 보조금교부채권 그 자체가 아니라 채무자의 제3채무자 해제농업협동조합에 대한 예금채권이고" -/
  f1 : w.kind = some .deposit
  /-- [s6] 원문: "제1심법원에 채권압류 및 추심명령을 신청하였음을 알 수 있는바" -/
  f2 : w.order = some .collect
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.basicProperty = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FiledBefore w 20110706 → NotExempt w := by
  intro h
  exact .depositOld hf.f1 (by simp [hf.f3]) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C96Ma1302_1303
