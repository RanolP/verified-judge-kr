import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-04-29 선고 2008다65860 (신주발행무효)

원문: precedent-kr `민사/대법원/대법원_2010-04-29_2008다65860.md` (sha256 `d6c1c603b3959c8a…`).
문장 대장: `docs/corpnull429/ledger/2008다65860.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2008Da65860

namespace I1

/-!
## 쟁점 2008다65860-1 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s12] 원문: "1차 신주발행을 무효로 할 수 없다고 판단하였는바, 원심이 인정한 사실관계에 비추어 보면 위와 같은 원심판단은 위 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 순환: 가처분 회피 목적, 정관상 제3자 발행 요건, 발행가액의 불공정, 이사회의 흠이 모두 원고들이 다툰 점이고 판결문에는 이를 부정한 평가만 있다. 원심이 인정한 구체적 사실은 "판시와 같은 사실"로 줄여 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1차 신주발행" -/
  f1 : w.act = some .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008다65860-2 — 보정용

법원의 결론: 무효사유가 있다(본안)
[s18] 원문: "결국 2차 신주발행은 무효로 보아야 할 것이다"

**미증명** (no_facts): 순환: 이사회결의의 법령·정관 위반(otherBreach), 현저한 불공정(unfair), 묵과할 수 없는 정도(gross)가 보조참가인들이 다툰 점에 대한 대법원의 평가다. 이사 선임 결의 취소와 가처분, 지분 변화의 사실에서 이 평가를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2차 신주발행에서는 참가인 1과 그 우호주주들만이 신주 37,222주를 인수하고" -/
  f1 : w.act = some .shares
  /-- [s16] 원문: "2차 신주발행에서는 참가인 1과 그 우호주주들만이 신주 37,222주를 인수하고" -/
  f2 : w.subscribed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    subscribed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2008Da65860
