import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-07-28 선고 2020도8336 (명예훼손·모욕)

원문: precedent-kr `형사/대법원/대법원_2022-07-28_2020도8336.md` (sha256 `d1b7d91de55460d1…`).
문장 대장: `docs/defamation/ledger/2020도8336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do8336

namespace I1

/-!
## 쟁점 2020도8336-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s40] 원문: "원심판결에는 명예훼손죄와 모욕죄의 공연성에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "공소외 1 한 사람에게만 한 것이다" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "전파가능성에 대한 인식과 위험을 용인하는 내심의 의사에 기하여 이 사건 각 발언을 하였다고 단정하기 어렵다" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, G307False, False_, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도8336-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s40] 원문: "원심판결에는 명예훼손죄와 모욕죄의 공연성에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "공소외 1 한 사람에게만 한 것이다" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "전파가능성에 대한 인식과 위험을 용인하는 내심의 의사에 기하여 이 사건 각 발언을 하였다고 단정하기 어렵다" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G311 w := by
  simp [G311, Public, Eligible, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2020Do8336
