import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 수원지방법원 1997-12-16 선고 97카합7333 (주식상장금지가처분)

원문: precedent-kr `민사/하급심/수원지방법원_1997-12-16_97카합7333.md` (sha256 `5675e371888c17f2…`).
문장 대장: `docs/corpnull429/ledger/97카합7333.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C97KaHap7333

namespace I1

/-!
## 쟁점 97카합7333-1 — hold-out(사후 검증)

법원의 결론: 원고적격이 있다
[s30] 원문: "피신청인 회사의 주주인 신청인은"

**미증명** (no_facts): 판결문은 신청인을 "실질주주"라고만 하고 (실질)주주명부에 적혀 있다고 말하지 않는다. plaintiff := shareholder는 주주명부상 주주를 뜻해 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 전환사채라고 한다)를 발행하기로 결의하고, 같은 날" -/
  f1 : w.act = some .bond

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97카합7333-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s45] 원문: "다른 주주들의 이익을 실질적으로 침해하는 것으로서 객관적인 정당성을 결여하고 있어 이를 무효로 보아야 할 것이므로"

**미증명** (no_facts): 순환: 지배권 승계가 주된 목적이고 객관적 정당성이 없다는 점(unfair)과 거래 안전을 고려해도 무효로 할 정도라는 점(gross)이 바로 다툰 점이다. 정관의 근거는 법원이 적법하다고 보았고 2001. 7. 24. 전의 발행이라, 경영상 필요가 없다는 갈래로도 신주인수권 침해가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 전환사채라고 한다)를 발행하기로 결의하고, 같은 날" -/
  f1 : w.act = some .bond
  /-- [s18] 원문: "위 신청외 1에게 450억 원 상당을, 삼성물산에게 150억 원 상당을 발행하였다" -/
  f2 : w.offeredProRata = some false
  /-- [s18] 원문: "피신청인 회사는 1997. 3. 24. 이사회를 개최하여" -/
  f3 : w.actOn = some 19970324

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    offeredProRata := some false
    actOn := some 19970324 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 97카합7333-3 — hold-out(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s46] 원문: "그 사법적 효력까지 부인할 수는 없다고 할 것이다"

**미증명** (no_facts): 순환: 계열회사에 한 발행이 지배주주의 이익만을 위한 것인지, 현저히 불공정한지가 다툰 점이고, 무효가 아니라는 결론은 이를 부정한 법원의 평가에서 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 전환사채라고 한다)를 발행하기로 결의하고, 같은 날" -/
  f1 : w.act = some .bond

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C97KaHap7333
