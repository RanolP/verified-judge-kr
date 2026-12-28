import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-03-15 선고 2006도9314 (마약류관리에관한법률위반(향정)·마약류관리에관한법률위반(대마))

원문: precedent-kr `형사/대법원/대법원_2007-03-15_2006도9314.md` (sha256 `a9dcbb46269e5a86…`).
문장 대장: `docs/confisc48/ledger/2006도9314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2006Do9314

namespace I1

/-!
## 쟁점 2006도9314-1 — 보정용

법원의 결론: 명한 추징액이 틀렸다
[s23] 원문: "추징가액 산정에 관한 법리를 오해하여 적은 금액이 추징된 것이지만"

이 판결이 스스로 세운 법리로 증명함: punitive_drug
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "마약류 관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s22] 원문: "합계 금 400만 원 상당의 필로폰의 매매를 알선하였다는 범죄사실을 유죄로 인정하였는바" -/
  f2 : w.total = some 4000000
  /-- [s23] 원문: "원심이 861,500원만 추징한 것" -/
  f3 : w.ordered = some 861500
  /-- [s22] 원문: "매매를 알선하였다는 범죄사실을 유죄로 인정하였는바, 위 법리에 비추어 보면 원심으로서는 피고인이 매매를 알선한 필로폰을" -/
  f4 : w.link = some .drugItem

theorem holding (w : World) (hf : Findings w) : ¬ AmountRight w := by
  apply not_right_of_mismatch
  simp [AmountMatches, DueAmount, Discretionary, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    total := some 4000000
    ordered := some 861500
    link := some .drugItem }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도9314-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "추징금을 다투는 상고이유의 주장은 받아들이지 않는다"

**미증명** (court_undetermined): 재판선고시의 가격이 기준이라는 일반 법리(s14)만 말했다. 원심이 어느 시점의 가격으로 매겼는지, 그 시점이 옳은지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "마약류 관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2006Do9314
