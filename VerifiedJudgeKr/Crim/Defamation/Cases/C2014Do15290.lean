import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2016-12-27 선고 2014도15290 (모욕·정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2016-12-27_2014도15290.md` (sha256 `e356151a2d546d1f…`).
문장 대장: `docs/defamation/ledger/2014도15290.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2014Do15290

namespace I1

/-!
## 쟁점 2014도15290-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s9] 원문: "지방자치단체도 그 피해자가 될 수 있다는 그릇된 전제에서 고흥군에 대하여 위 각 죄가 성립한다고 판단한 원심판결에는 명예훼손죄와 모욕죄의 피해자에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: gov_not_victim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "고흥군은 지방자치단체로서" -/
  f1 : w.victim = some .stateOrLocal

theorem holding (w : World) (hf : Findings w) : ¬ G311 w ∧ ¬ G70Fact w ∧ ¬ G70False w := by
  simp [G311, Eligible, G70Fact, G70False, Base, Core, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    victim := some .stateOrLocal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도15290-2 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s12] 원문: "위와 같은 원심판결에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여 사실을 오인하거나 모욕죄의 위법성 조각사유에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다."

**미증명** (no_facts): 모욕의 고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "고흥군청 홈페이지에 게재한 글" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "고흥군수인 공소외인 개인에 대한 경멸적인 의사를 표현한 것" -/
  a1 : w.identified
  /-- [s11] 원문: "경멸적인 의사를 표현한 것" -/
  a2 : w.insulting
  /-- [s11] 원문: "사회상규에 비추어 널리 허용된다거나 위법성을 조각하는 사유에 해당한다고 볼 수 없다" -/
  a3 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    identified := True
    insulting := True
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2014Do15290
