import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 1997-05-13 선고 97라36 (의결권행사금지가처분)

원문: precedent-kr `민사/하급심/서울고등법원_1997-05-13_97라36.md` (sha256 `fcf541e6bbfb884d…`).
문장 대장: `docs/corpnull429/ledger/97라36.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C97Ra36

namespace I1

/-!
## 쟁점 97라36-1 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해했다
[s21] 원문: "이 사건 전환사채의 발행은 주주의 신주인수권을 실질적으로 침해한 위법이 있어"

**미증명** (rule_gap): 2001. 7. 24. 전의 발행에 대해 규칙은 정관의 근거가 없을 때만 신주인수권 침해로 본다. 이 결정은 정관의 근거를 말하지 않고, 경영권 방어를 위해 전환사채제도를 남용하여 사실상 신주를 발행했다는 이유로 신주인수권의 실질적 침해를 인정했다. 이 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "인수인들은 발행 당일로 위 400억 원의 전환사채를 전액 인수하여" -/
  f1 : w.act = some .bond
  /-- [s20] 원문: "기존 주주를 완전히 배제한 채 제3자인 우호 세력에게" -/
  f2 : w.offeredProRata = some false
  /-- [s16] 원문: "1997. 1. 7. 전격적으로 전환사채를 발행케 하였는바" -/
  f3 : w.actOn = some 19970107

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    offeredProRata := some false
    actOn := some 19970107 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97라36-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s22] 원문: "이 사건 전환사채 발행은 현저하게 불공정한 방법에 의한 발행으로서 이 점에서도 무효라고 보아야 한다"

**미증명** (no_facts): 순환: 현저하게 불공정한 방법인지(unfair), 거래 안전을 고려해도 무효로 할 만큼 위법이 중대한지(gross)가 바로 다툰 점에 대한 법원의 평가다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "인수인들은 발행 당일로 위 400억 원의 전환사채를 전액 인수하여" -/
  f1 : w.act = some .bond
  /-- [s20] 원문: "기존 주주를 완전히 배제한 채 제3자인 우호 세력에게" -/
  f2 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C97Ra36
