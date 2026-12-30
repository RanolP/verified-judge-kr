import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-06-14 선고 2007도2451 (도박개장)

원문: precedent-kr `형사/대법원/대법원_2007-06-14_2007도2451.md` (sha256 `e3dccc564430be12…`).
문장 대장: `docs/confisc48/ledger/2007도2451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do2451

namespace I1

/-!
## 쟁점 2007도2451-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s8] 원문: "위와 같은 원심의 사실인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 범죄수익을 특정할 수 없다는 것 자체가 검사의 상고로 다투어진 점이고, 판결문은 이익 액수를 인정할 자료가 부족하다는 원심의 판단만 든다. 그 판단을 `quantifiable = some false`로 받으면 결론을 전제로 두는 것이라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조 제1호 [별표] 제1호, 제8조, 제10조" -/
  f1 : w.basis = .poca

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007도2451-2 — 보정용

법원의 결론: 몰수·추징이 임의적이다(법원의 재량)
[s6] 원문: "법 제10조 소정의 추징은 임의적인 것이므로"

**미증명** (other): 재량이라는 말은 법리 문장(s6)에만 있고, 실제로 다투고 판단한 것은 금액을 특정할 수 있는지다(s7, s8). 근거 조항 하나로 나오는 Discretionary를 이 쟁점의 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조 제1호 [별표] 제1호, 제8조, 제10조" -/
  f1 : w.basis = .poca

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2007Do2451
