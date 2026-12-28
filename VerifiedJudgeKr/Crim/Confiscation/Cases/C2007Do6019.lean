import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-10-12 선고 2007도6019 (음반·비디오물및게임물에관한법률위반·도박개장·사기)

원문: precedent-kr `형사/대법원/대법원_2007-10-12_2007도6019.md` (sha256 `28d9bffde6ae8753…`).
문장 대장: `docs/confisc48/ledger/2007도6019.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do6019

namespace I1

/-!
## 쟁점 2007도6019-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s16] 원문: "본사 몫의 환전수수료와 판돈의 1.5%에 해당하는 본사 몫의 딜러비를 합산한 총 본사 수익금에서"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조 제1호 [별표] 제1호, 제8조, 제10조" -/
  f1 : w.basis = .poca
  /-- [s15] 원문: "그 환전수수료 중 80%는 가맹점 몫으로, 나머지 20%는 본사 몫으로 분배된 사실" -/
  f2 : w.flow = some .toAccomplice

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  intro c
  have h := c.2.2.2.2.1
  cases hs : w.side with
  | none => simp [Attributed, hf.f1, hs] at h
  | some s => cases s <;> simp [Attributed, TakerKeeps, hf.f1, hf.f2, hs] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    flow := some .toAccomplice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007도6019-2 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s16] 원문: "총 본사 수익금에서 공소외 2의 몫을 제외한 나머지 금액이라 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조 제1호 [별표] 제1호, 제8조, 제10조" -/
  f1 : w.basis = .poca
  /-- [s15] 원문: "본사 수익분은 이를 다시 피고인 74%, 도박프로그램 개발자인 공소외 2 26%의 각 비율로 분배된 사실" -/
  f2 : w.flow = some .toAccomplice

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  intro c
  have h := c.2.2.2.2.1
  cases hs : w.side with
  | none => simp [Attributed, hf.f1, hs] at h
  | some s => cases s <;> simp [Attributed, TakerKeeps, hf.f1, hf.f2, hs] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    flow := some .toAccomplice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2007Do6019
