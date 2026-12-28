import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1995-02-28 선고 94다34579 (신주발행무효)

원문: precedent-kr `민사/대법원/대법원_1995-02-28_94다34579.md` (sha256 `85ccafaa999a0f96…`).
문장 대장: `docs/corpnull429/ledger/94다34579.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C94Da34579

namespace I1

/-!
## 쟁점 94다34579-1 — 보정용

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s13] 원문: "피고 회사가 원고 1에게 상법 제418조 제1항 소정의 주주의 신주인수권을 배제한 바 없고"

**미증명** (no_facts): 인정사실은 원고들이 "신주인수권배정 및 신주청약요령을 통지받았"고 대금을 내지 않아 실권되었다는 것이다. 가진 주식 수에 따라 배정했다는 말이 없어 offeredProRata로 옮기면 구절보다 더 말하게 된다. "신주인수권을 배제한 바 없고"는 증명하려는 결론 자체여서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 해 10.26. 신주를 발행함으로써" -/
  f1 : w.act = some .shares
  /-- [s8] 원문: "같은 해 10.26. 신주를 발행함으로써" -/
  f2 : w.actOn = some 19911026

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 19911026 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다34579-2 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s13] 원문: "그러한 사유만으로는 위 신주발행이 현저하게 불공정한 방법에 의한 신주발행으로서 무효라고 볼 수도 없으므로"

**미증명** (no_facts): 순환: 현저한 불공정(unfair)과 묵과할 수 없는 정도(gross)가 바로 다툰 점이어서 이를 부정한 법원의 평가를 전제로 받을 수 없다. 전제인 주주총회 결의의 흠은 취소사유에 그친다는 판단(s12)은 이 영역이 다루지 않는 결의취소의 법리다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 해 10.26. 신주를 발행함으로써" -/
  f1 : w.act = some .shares
  /-- [s8] 원문: "같은 해 10.26. 신주를 발행함으로써" -/
  f2 : w.actOn = some 19911026

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 19911026 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C94Da34579
