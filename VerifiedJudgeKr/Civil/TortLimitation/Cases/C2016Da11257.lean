import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-07-29 선고 2016다11257 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2021-07-29_2016다11257.md` (sha256 `28a6ac912929d4fb…`).
문장 대장: `docs/tort766/ledger/2016다11257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2016Da11257

namespace I1

/-!
## 쟁점 2016다11257-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s25] 원문: "그 손해에 대한 배상청구권은 늦어도 종전에 예측된 여명기간이 지난 때부터 민법 제766조 제1항에서 정한 소멸시효기간이 진행된다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: life_overrun
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2012. 7. 16. 피고를 상대로 다시 손해배상을 청구하는 소를 제기하였다" -/
  f1 : w.claimDate = some 20120716
  /-- [s23] 원문: "피고를 상대로 다시 손해배상을 청구하는 소를 제기하였다" -/
  f2 : w.basis = .tort
  /-- [s18] 원문: "소외 2는 2002. 4. 16. 05:50경" -/
  f3 : w.actDate = some 20020416
  /-- [s21] 원문: "이 사건 사고일부터 4.982년의 여명이 기대된다" -/
  f4 : ∃ a p, w.actDate = some a ∧ w.predictedLifeEnd = some p ∧ p ≤ addYears a 5

theorem holding (w : World) (hf : Findings w) : OverrunLapsed w := by
  obtain ⟨a, p, ha, hp, hle⟩ := hf.f4
  have e : a = 20020416 := by rw [hf.f3] at ha; exact (Option.some.inj ha).symm
  subst e
  exact ⟨hf.f2, p, 20120716, hp, hf.f1, addYears_lt_of_le hle (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20120716
    actDate := some 20020416
    predictedLifeEnd := some 20070410 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20020416, 20070410, rfl, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2016Da11257
