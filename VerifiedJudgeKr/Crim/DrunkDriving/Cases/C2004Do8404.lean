import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-11-09 선고 2004도8404 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2006-11-09_2004도8404.md` (sha256 `2c9b3221bfa9704c…`).
문장 대장: `docs/dui44/ledger/2004도8404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do8404

namespace I1

/-!
## 쟁점 2004도8404-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "피고인을 음주측정거부에 관한 도로교통법 위반죄로 처벌할 수 없다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: unlawful_arrest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것) 제41조 제2항" -/
  f1 : w.lawBefore = some 7545
  /-- [s11] 원문: "체포·감금된 상태에서 이 사건 음주측정요구를 받게 되었으므로" -/
  f2 : w.inCustody = true
  /-- [s11] 원문: "피고인이 이 사건 오토바이를 운전하여 자신의 집에 도착한 상태에서" -/
  f3 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위법하게 체포·감금된 상태" -/
  a1 : ¬ w.custodyLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalExcepted w := by
  exact Or.inl ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    inCustody := true
    operation := some .drove
    custodyLawful := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2004Do8404
