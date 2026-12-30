import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2000-01-21 선고 97다1013 (구상금)

원문: precedent-kr `민사/대법원/대법원_2000-01-21_97다1013.md` (sha256 `79ad7e24600d0ff1…`).
문장 대장: `docs/guar428/ledger/97다1013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C97Da1013

namespace I1

/-!
## 쟁점 97다1013-1 — 검증용(사후 검증)

법원의 결론: 주채무의 변경이 있어도 보증채무가 소멸하지 않았다
[s48] 원문: "보증채무가 주채무의 변경으로 인하여 완전히 소멸하였다고 볼 수는 없다"

**미증명** (other): 순환. 다툰 점의 답이 "주채무의 동일성을 해치는 경개로 평가할 수는 없고"(s48)라는 평가 하나(¬ w.identityLost)이고, 그것을 받으면 결론이 바로 나온다. 동일성을 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "시티프랜이 1991. 1. 10. 피고들과 제1심 공동피고 2, 제1심 공동피고 3의 연대보증 아래 원고와 사이에 이행(지급)보증보험계약" -/
  f1 : w.madeOn = 19910110

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 19910110 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97다1013-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s57] 원문: "아무런 심리도 하지 아니한 채 주채무 변경을 원인으로 하는 피고들의 면책항변을 전부 배척하고 만 것은"

**미증명** (court_undetermined): 대법원은 가중된 만큼 보증인의 책임을 늘릴 수 없다고 했으나, 주채무를 변경한 것인지와 두 컴퓨터의 교환가치의 차이를 심리하라고 파기환송해 책임이 줄어드는지와 그 액을 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "시티프랜이 1991. 1. 10. 피고들과 제1심 공동피고 2, 제1심 공동피고 3의 연대보증 아래 원고와 사이에 이행(지급)보증보험계약" -/
  f1 : w.madeOn = 19910110

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 19910110 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C97Da1013
