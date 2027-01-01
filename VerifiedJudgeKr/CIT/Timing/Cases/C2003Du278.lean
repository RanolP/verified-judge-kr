import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-12-09 선고 2003두278 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-09_2003두278.md` (sha256 `7e025f516f05d97a…`).
문장 대장: `docs/cit40/ledger/2003두278.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du278

namespace I2

/-!
## 쟁점 2003두278-2 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s12] 원문: "원심의 위와 같은 인정과 판단은 옳은 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: bondCatchUp
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "당초 처분보다 손금산입액을 감소시켜서 1993 사업연도 법인세를 1,871,976,611원 증액하는 처분" -/
  f1 : w.disp = false
  /-- [s11] 원문: "상환기간에 안분하여 손금처리하는 사채할인발행차금 내지는 선지급이자인 사실, 피고는 원고가 이 사건 사채인수수수료를 사채발행비로 계상한 잘못을 1993 사업연도부터 바로잡음에 있어, 이미 국세부과권의 제척기간이 경과한 1990 사업연도부터 1992 사업연도까지 발생한 사채인수수수료를 사채할인발행차금으로 계상하여 월할 상각한 총금액 중 1992 사업연도까지 사채발행비로 계상되어 이미 손금산입된 금액은 그대로 두고, 나머지 금액을 1993. 1. 1. 이후로 안분하여" -/
  f2 : w.bondDiscountIn = true
  /-- [s8] 원문: "1993 사업연도 법인세를" -/
  f3 : w.yName = some 1993

theorem holding (w : World) (hf : Findings w) : StruckX w := by
  exact Or.inr ⟨hf.f1, Or.inr (.bondDiscount hf.f2 ⟨1993, hf.f3, by decide, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    bondDiscountIn := true
    yName := some 1993 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2003Du278
